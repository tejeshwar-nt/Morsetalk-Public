//
//  CreditScreen.swift
//  MorseTalkiOSClub
//
//  Created by Rahul Narayanan on 4/11/23.
//
import SwiftUI
extension Animation {
    static func ripple() -> Animation {
        Animation.spring(dampingFraction: 0.5)
    }
}
struct CreditScreen: View {
    let names : [String] = ["Sankaet", "Rahul", "Yash", "Andrew", "Tejeshwar", "Khushi", "Jongin", "Shreya", "Julien", "Anand"]
    let values: [String] = ["... .- -. -.- .- . -", ".-. .- .... ..- .-..", "-.-- .- ... ....", ".- -. -.. .-. . .--", "- . .--- . ... ....", "-.- .... ..- ...", ".--- --- -. --.", "... .... .-. . -.--", ".--- ..- .-.. .. . -.", ".- -. .- -. -.."]
    @State private var isExpanded : [Bool] = [false, false, false, false, false, false, false, false, false, false]
    
    var body: some View {
        VStack {
            ForEach(0..<values.count, id: \.self) {i in
                HStack {
                    if (isExpanded[i]) {
                        Text(names[i])
                            .padding(10)
                            .font(.title)
                            .onTapGesture {
                                isExpanded[i].toggle()
                            }
                    } else {
                        let morse = values[i]
                        HStack {
                            ForEach (Array(morse), id: \.self){ myvalue in
                                if myvalue == "." {
                                    Circle()
                                        .frame(width: 10, height: 10, alignment: .leading)
                                        .foregroundColor(.orange)
                                } else if myvalue == "-" {
                                    RoundedRectangle(cornerRadius: 2.5)
                                        .frame(width: 25, height: 10, alignment: .leading)
                                        .foregroundColor(.accentColor)
                                }
                            }
                        }
                        .onTapGesture {
                            isExpanded[i].toggle()
                        }
                        .padding(10)
                    }
                }
                .background{
                    RoundedRectangle(cornerRadius: 15, style: .continuous)
                        .fill(.thinMaterial)
                }
                .animation(.spring(), value: isExpanded)
            }
        }
    }
}
struct CreditScreen_Previews: PreviewProvider {
    static var previews: some View {
        CreditScreen()
    }
}
