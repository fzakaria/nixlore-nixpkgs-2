From: "jmoh932" <jmoh932@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build OSX Cocoa application with go_1_{18,19} will failed
Date: Fri, 13 Jan 2023 17:05:47 +0000
Message-ID: <210558.c1382144139@nixpkgs.nixlore.dev>
In-Reply-To: <210558@nixpkgs.nixlore.dev>
References: <210558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210558#issuecomment-1382144139
X-GitHub-Login: jmoh932
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And my error log,

```
this derivation will be built:
  /nix/store/9fyz1fhr909chcjvh5rsh1p6d3kmym8v-cocoa_nix-0.0.drv
building '/nix/store/9fyz1fhr909chcjvh5rsh1p6d3kmym8v-cocoa_nix-0.0.drv'...
unpacking sources
unpacking source archive /nix/store/sapgqvcp0jhr6lr9lsyvy56saa20nfxg-cocoa_nix
source root is cocoa_nix
patching sources
configuring
no configure script, doing nothing
building
In file included from blabla.c:1:
In file included from /nix/store/5nnmx7flyahmkkwbg3ki5s98qd34n571-apple-framework-Cocoa/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h:158:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h:8:
In file included from /nix/store/8xhpgk4vbpjyfns9r5hkpyv1mfhfaisa-apple-framework-ApplicationServices/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:31:
In file included from /nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h:11:
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h:26:51: error: expected ';' after top level declarator
CSEXTERN CFStringRef kColorSyncGenericGrayProfile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);          /* com.apple.ColorSync.GenericGray  */
                                                  ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:99:71: note: expanded from macro 'CS_AVAILABLE_PUBLIC_STARTING'
#define CS_AVAILABLE_PUBLIC_STARTING(_1,_2) CS_AVAILABLE_STARTING(_1) CS_UNAVAILABLE_EMBEDDED
                                                                      ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:96:69: note: expanded from macro 'CS_UNAVAILABLE_EMBEDDED'
#define CS_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos, macCatalyst)
                                                                    ^
In file included from blabla.c:1:
In file included from /nix/store/5nnmx7flyahmkkwbg3ki5s98qd34n571-apple-framework-Cocoa/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h:158:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h:8:
In file included from /nix/store/8xhpgk4vbpjyfns9r5hkpyv1mfhfaisa-apple-framework-ApplicationServices/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:31:
In file included from /nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h:11:
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h:27:58: error: expected ';' after top level declarator
CSEXTERN CFStringRef kColorSyncGenericGrayGamma22Profile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);   /* com.apple.ColorSync.GenericGrayGamma2.2  */
                                                         ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:99:71: note: expanded from macro 'CS_AVAILABLE_PUBLIC_STARTING'
#define CS_AVAILABLE_PUBLIC_STARTING(_1,_2) CS_AVAILABLE_STARTING(_1) CS_UNAVAILABLE_EMBEDDED
                                                                      ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:96:69: note: expanded from macro 'CS_UNAVAILABLE_EMBEDDED'
#define CS_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos, macCatalyst)
                                                                    ^
In file included from blabla.c:1:
In file included from /nix/store/5nnmx7flyahmkkwbg3ki5s98qd34n571-apple-framework-Cocoa/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h:158:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h:8:
In file included from /nix/store/8xhpgk4vbpjyfns9r5hkpyv1mfhfaisa-apple-framework-ApplicationServices/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:31:
In file included from /nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h:11:
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h:28:50: error: expected ';' after top level declarator
CSEXTERN CFStringRef kColorSyncGenericRGBProfile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);           /* com.apple.ColorSync.GenericRGB   */
                                                 ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:99:71: note: expanded from macro 'CS_AVAILABLE_PUBLIC_STARTING'
#define CS_AVAILABLE_PUBLIC_STARTING(_1,_2) CS_AVAILABLE_STARTING(_1) CS_UNAVAILABLE_EMBEDDED
                                                                      ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:96:69: note: expanded from macro 'CS_UNAVAILABLE_EMBEDDED'
#define CS_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos, macCatalyst)
                                                                    ^
In file included from blabla.c:1:
In file included from /nix/store/5nnmx7flyahmkkwbg3ki5s98qd34n571-apple-framework-Cocoa/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h:158:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h:8:
In file included from /nix/store/8xhpgk4vbpjyfns9r5hkpyv1mfhfaisa-apple-framework-ApplicationServices/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:31:
In file included from /nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h:11:
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h:29:51: error: expected ';' after top level declarator
CSEXTERN CFStringRef kColorSyncGenericCMYKProfile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);          /* com.apple.ColorSync.GenericCMYK  */
                                                  ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:99:71: note: expanded from macro 'CS_AVAILABLE_PUBLIC_STARTING'
#define CS_AVAILABLE_PUBLIC_STARTING(_1,_2) CS_AVAILABLE_STARTING(_1) CS_UNAVAILABLE_EMBEDDED
                                                                      ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:96:69: note: expanded from macro 'CS_UNAVAILABLE_EMBEDDED'
#define CS_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos, macCatalyst)
                                                                    ^
In file included from blabla.c:1:
In file included from /nix/store/5nnmx7flyahmkkwbg3ki5s98qd34n571-apple-framework-Cocoa/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h:158:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h:8:
In file included from /nix/store/8xhpgk4vbpjyfns9r5hkpyv1mfhfaisa-apple-framework-ApplicationServices/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:31:
In file included from /nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h:11:
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h:30:49: error: expected ';' after top level declarator
CSEXTERN CFStringRef kColorSyncDisplayP3Profile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);            /* com.apple.ColorSync.DisplayP3 */
                                                ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:99:71: note: expanded from macro 'CS_AVAILABLE_PUBLIC_STARTING'
#define CS_AVAILABLE_PUBLIC_STARTING(_1,_2) CS_AVAILABLE_STARTING(_1) CS_UNAVAILABLE_EMBEDDED
                                                                      ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:96:69: note: expanded from macro 'CS_UNAVAILABLE_EMBEDDED'
#define CS_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos, macCatalyst)
                                                                    ^
In file included from blabla.c:1:
In file included from /nix/store/5nnmx7flyahmkkwbg3ki5s98qd34n571-apple-framework-Cocoa/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h:158:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h:8:
In file included from /nix/store/8xhpgk4vbpjyfns9r5hkpyv1mfhfaisa-apple-framework-ApplicationServices/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:31:
In file included from /nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h:11:
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h:31:44: error: expected ';' after top level declarator
CSEXTERN CFStringRef kColorSyncSRGBProfile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                 /* com.apple.ColorSync.sRGB         */
                                           ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:99:71: note: expanded from macro 'CS_AVAILABLE_PUBLIC_STARTING'
#define CS_AVAILABLE_PUBLIC_STARTING(_1,_2) CS_AVAILABLE_STARTING(_1) CS_UNAVAILABLE_EMBEDDED
                                                                      ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:96:69: note: expanded from macro 'CS_UNAVAILABLE_EMBEDDED'
#define CS_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos, macCatalyst)
                                                                    ^
In file included from blabla.c:1:
In file included from /nix/store/5nnmx7flyahmkkwbg3ki5s98qd34n571-apple-framework-Cocoa/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h:158:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h:8:
In file included from /nix/store/8xhpgk4vbpjyfns9r5hkpyv1mfhfaisa-apple-framework-ApplicationServices/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:31:
In file included from /nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h:11:
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h:32:52: error: expected ';' after top level declarator
CSEXTERN CFStringRef kColorSyncAdobeRGB1998Profile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);         /* com.apple.ColorSync.AdobeRGB1998 */
                                                   ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:99:71: note: expanded from macro 'CS_AVAILABLE_PUBLIC_STARTING'
#define CS_AVAILABLE_PUBLIC_STARTING(_1,_2) CS_AVAILABLE_STARTING(_1) CS_UNAVAILABLE_EMBEDDED
                                                                      ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:96:69: note: expanded from macro 'CS_UNAVAILABLE_EMBEDDED'
#define CS_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos, macCatalyst)
                                                                    ^
In file included from blabla.c:1:
In file included from /nix/store/5nnmx7flyahmkkwbg3ki5s98qd34n571-apple-framework-Cocoa/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h:158:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h:8:
In file included from /nix/store/8xhpgk4vbpjyfns9r5hkpyv1mfhfaisa-apple-framework-ApplicationServices/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:31:
In file included from /nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h:11:
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h:33:50: error: expected ';' after top level declarator
CSEXTERN CFStringRef kColorSyncGenericLabProfile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);           /* com.apple.ColorSync.GenericLab */
                                                 ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:99:71: note: expanded from macro 'CS_AVAILABLE_PUBLIC_STARTING'
#define CS_AVAILABLE_PUBLIC_STARTING(_1,_2) CS_AVAILABLE_STARTING(_1) CS_UNAVAILABLE_EMBEDDED
                                                                      ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:96:69: note: expanded from macro 'CS_UNAVAILABLE_EMBEDDED'
#define CS_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos, macCatalyst)
                                                                    ^
In file included from blabla.c:1:
In file included from /nix/store/5nnmx7flyahmkkwbg3ki5s98qd34n571-apple-framework-Cocoa/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h:158:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h:8:
In file included from /nix/store/8xhpgk4vbpjyfns9r5hkpyv1mfhfaisa-apple-framework-ApplicationServices/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:31:
In file included from /nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h:11:
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h:34:50: error: expected ';' after top level declarator
CSEXTERN CFStringRef kColorSyncGenericXYZProfile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);           /* com.apple.ColorSync.GenericXYZ */
                                                 ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:99:71: note: expanded from macro 'CS_AVAILABLE_PUBLIC_STARTING'
#define CS_AVAILABLE_PUBLIC_STARTING(_1,_2) CS_AVAILABLE_STARTING(_1) CS_UNAVAILABLE_EMBEDDED
                                                                      ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:96:69: note: expanded from macro 'CS_UNAVAILABLE_EMBEDDED'
#define CS_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos, macCatalyst)
                                                                    ^
In file included from blabla.c:1:
In file included from /nix/store/5nnmx7flyahmkkwbg3ki5s98qd34n571-apple-framework-Cocoa/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h:158:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h:8:
In file included from /nix/store/8xhpgk4vbpjyfns9r5hkpyv1mfhfaisa-apple-framework-ApplicationServices/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:31:
In file included from /nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h:11:
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h:36:52: error: expected ';' after top level declarator
CSEXTERN CFStringRef kColorSyncACESCGLinearProfile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);         /* com.apple.ColorSync.ACESCGLinear */
                                                   ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:99:71: note: expanded from macro 'CS_AVAILABLE_PUBLIC_STARTING'
#define CS_AVAILABLE_PUBLIC_STARTING(_1,_2) CS_AVAILABLE_STARTING(_1) CS_UNAVAILABLE_EMBEDDED
                                                                      ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:96:69: note: expanded from macro 'CS_UNAVAILABLE_EMBEDDED'
#define CS_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos, macCatalyst)
                                                                    ^
In file included from blabla.c:1:
In file included from /nix/store/5nnmx7flyahmkkwbg3ki5s98qd34n571-apple-framework-Cocoa/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h:158:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h:8:
In file included from /nix/store/8xhpgk4vbpjyfns9r5hkpyv1mfhfaisa-apple-framework-ApplicationServices/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:31:
In file included from /nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h:11:
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h:37:45: error: expected ';' after top level declarator
CSEXTERN CFStringRef kColorSyncDCIP3Profile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                /* com.apple.ColorSync.DCIP3 */
                                            ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:99:71: note: expanded from macro 'CS_AVAILABLE_PUBLIC_STARTING'
#define CS_AVAILABLE_PUBLIC_STARTING(_1,_2) CS_AVAILABLE_STARTING(_1) CS_UNAVAILABLE_EMBEDDED
                                                                      ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:96:69: note: expanded from macro 'CS_UNAVAILABLE_EMBEDDED'
#define CS_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos, macCatalyst)
                                                                    ^
In file included from blabla.c:1:
In file included from /nix/store/5nnmx7flyahmkkwbg3ki5s98qd34n571-apple-framework-Cocoa/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h:158:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h:8:
In file included from /nix/store/8xhpgk4vbpjyfns9r5hkpyv1mfhfaisa-apple-framework-ApplicationServices/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:31:
In file included from /nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h:11:
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h:38:47: error: expected ';' after top level declarator
CSEXTERN CFStringRef kColorSyncITUR709Profile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);              /* com.apple.ColorSync.ITUR709 */
                                              ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:99:71: note: expanded from macro 'CS_AVAILABLE_PUBLIC_STARTING'
#define CS_AVAILABLE_PUBLIC_STARTING(_1,_2) CS_AVAILABLE_STARTING(_1) CS_UNAVAILABLE_EMBEDDED
                                                                      ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:96:69: note: expanded from macro 'CS_UNAVAILABLE_EMBEDDED'
#define CS_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos, macCatalyst)
                                                                    ^
In file included from blabla.c:1:
In file included from /nix/store/5nnmx7flyahmkkwbg3ki5s98qd34n571-apple-framework-Cocoa/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h:158:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h:8:
In file included from /nix/store/8xhpgk4vbpjyfns9r5hkpyv1mfhfaisa-apple-framework-ApplicationServices/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:31:
In file included from /nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h:11:
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h:39:48: error: expected ';' after top level declarator
CSEXTERN CFStringRef kColorSyncITUR2020Profile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);             /* com.apple.ColorSync.ITUR2020 */
                                               ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:99:71: note: expanded from macro 'CS_AVAILABLE_PUBLIC_STARTING'
#define CS_AVAILABLE_PUBLIC_STARTING(_1,_2) CS_AVAILABLE_STARTING(_1) CS_UNAVAILABLE_EMBEDDED
                                                                      ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:96:69: note: expanded from macro 'CS_UNAVAILABLE_EMBEDDED'
#define CS_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos, macCatalyst)
                                                                    ^
In file included from blabla.c:1:
In file included from /nix/store/5nnmx7flyahmkkwbg3ki5s98qd34n571-apple-framework-Cocoa/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h:158:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h:8:
In file included from /nix/store/8xhpgk4vbpjyfns9r5hkpyv1mfhfaisa-apple-framework-ApplicationServices/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:31:
In file included from /nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h:11:
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h:40:47: error: expected ';' after top level declarator
CSEXTERN CFStringRef kColorSyncROMMRGBProfile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);              /* com.apple.ColorSync.ROMMRGB */
                                              ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:99:71: note: expanded from macro 'CS_AVAILABLE_PUBLIC_STARTING'
#define CS_AVAILABLE_PUBLIC_STARTING(_1,_2) CS_AVAILABLE_STARTING(_1) CS_UNAVAILABLE_EMBEDDED
                                                                      ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:96:69: note: expanded from macro 'CS_UNAVAILABLE_EMBEDDED'
#define CS_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos, macCatalyst)
                                                                    ^
In file included from blabla.c:1:
In file included from /nix/store/5nnmx7flyahmkkwbg3ki5s98qd34n571-apple-framework-Cocoa/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h:158:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h:8:
In file included from /nix/store/8xhpgk4vbpjyfns9r5hkpyv1mfhfaisa-apple-framework-ApplicationServices/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:31:
In file included from /nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h:11:
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h:42:46: error: expected ';' after top level declarator
CSEXTERN CFStringRef kColorSyncProfileHeader CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);      /* com.apple.ColorSync.ProfileHeader */
                                             ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:99:71: note: expanded from macro 'CS_AVAILABLE_PUBLIC_STARTING'
#define CS_AVAILABLE_PUBLIC_STARTING(_1,_2) CS_AVAILABLE_STARTING(_1) CS_UNAVAILABLE_EMBEDDED
                                                                      ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:96:69: note: expanded from macro 'CS_UNAVAILABLE_EMBEDDED'
#define CS_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos, macCatalyst)
                                                                    ^
In file included from blabla.c:1:
In file included from /nix/store/5nnmx7flyahmkkwbg3ki5s98qd34n571-apple-framework-Cocoa/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h:158:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h:8:
In file included from /nix/store/8xhpgk4vbpjyfns9r5hkpyv1mfhfaisa-apple-framework-ApplicationServices/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:31:
In file included from /nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h:11:
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h:43:45: error: expected ';' after top level declarator
CSEXTERN CFStringRef kColorSyncProfileClass CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);       /* com.apple.ColorSync.ProfileClass */
                                            ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:99:71: note: expanded from macro 'CS_AVAILABLE_PUBLIC_STARTING'
#define CS_AVAILABLE_PUBLIC_STARTING(_1,_2) CS_AVAILABLE_STARTING(_1) CS_UNAVAILABLE_EMBEDDED
                                                                      ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:96:69: note: expanded from macro 'CS_UNAVAILABLE_EMBEDDED'
#define CS_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos, macCatalyst)
                                                                    ^
In file included from blabla.c:1:
In file included from /nix/store/5nnmx7flyahmkkwbg3ki5s98qd34n571-apple-framework-Cocoa/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h:158:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h:8:
In file included from /nix/store/8xhpgk4vbpjyfns9r5hkpyv1mfhfaisa-apple-framework-ApplicationServices/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:31:
In file included from /nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h:11:
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h:44:50: error: expected ';' after top level declarator
CSEXTERN CFStringRef kColorSyncProfileColorSpace CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);  /* com.apple.ColorSync.ProfileColorSpace */
                                                 ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:99:71: note: expanded from macro 'CS_AVAILABLE_PUBLIC_STARTING'
#define CS_AVAILABLE_PUBLIC_STARTING(_1,_2) CS_AVAILABLE_STARTING(_1) CS_UNAVAILABLE_EMBEDDED
                                                                      ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:96:69: note: expanded from macro 'CS_UNAVAILABLE_EMBEDDED'
#define CS_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos, macCatalyst)
                                                                    ^
In file included from blabla.c:1:
In file included from /nix/store/5nnmx7flyahmkkwbg3ki5s98qd34n571-apple-framework-Cocoa/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h:158:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h:8:
In file included from /nix/store/8xhpgk4vbpjyfns9r5hkpyv1mfhfaisa-apple-framework-ApplicationServices/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:31:
In file included from /nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h:11:
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h:45:43: error: expected ';' after top level declarator
CSEXTERN CFStringRef kColorSyncProfilePCS CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);         /* com.apple.ColorSync.PCS */
                                          ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:99:71: note: expanded from macro 'CS_AVAILABLE_PUBLIC_STARTING'
#define CS_AVAILABLE_PUBLIC_STARTING(_1,_2) CS_AVAILABLE_STARTING(_1) CS_UNAVAILABLE_EMBEDDED
                                                                      ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:96:69: note: expanded from macro 'CS_UNAVAILABLE_EMBEDDED'
#define CS_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos, macCatalyst)
                                                                    ^
In file included from blabla.c:1:
In file included from /nix/store/5nnmx7flyahmkkwbg3ki5s98qd34n571-apple-framework-Cocoa/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/Foundation.h:158:
In file included from /nix/store/jwfrmvkvgqxqcb4a2w92nsyg2lj0gkxn-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h:8:
In file included from /nix/store/8xhpgk4vbpjyfns9r5hkpyv1mfhfaisa-apple-framework-ApplicationServices/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:31:
In file included from /nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h:11:
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h:46:43: error: expected ';' after top level declarator
CSEXTERN CFStringRef kColorSyncProfileURL CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);         /* com.apple.ColorSync.ProfileURL */
                                          ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:99:71: note: expanded from macro 'CS_AVAILABLE_PUBLIC_STARTING'
#define CS_AVAILABLE_PUBLIC_STARTING(_1,_2) CS_AVAILABLE_STARTING(_1) CS_UNAVAILABLE_EMBEDDED
                                                                      ^
/nix/store/p2ki2y00pb3n53046wds8pplydkgvrr4-apple-framework-ColorSync-11.0.0/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h:96:69: note: expanded from macro 'CS_UNAVAILABLE_EMBEDDED'
#define CS_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos, macCatalyst)
                                                                    ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
error: builder for '/nix/store/9fyz1fhr909chcjvh5rsh1p6d3kmym8v-cocoa_nix-0.0.drv' failed with exit code 1
```
