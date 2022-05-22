From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Help with building qtbase for aarch64-darwin
Date: Sun, 22 May 2022 16:06:49 +0000
Message-ID: <174008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174008
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. get a computer with with Apple M1 or M1 pro SoC
2. `clone https://github.com/tanshihaj/nixpkgs.git`
3. `nix-build ./nixpkgs/ -A libsForQt515.qt5.qtbase`
4. wait about 3-4 hours

### Build log
```
zaripov-kamil-x:~ zaripov-kamil$ nix-build ./nixpkgs/ -A libsForQt515.qt5.qtbase
...
clang++ -c -pipe -stdlib=libc++ -O2 -std=c++1z -fvisibility=hidden -fvisibility-inlines-hidden -fno-exceptions -Wall -Wextra -Winconsistent-missing-override -Wobjc-interface-ivars -Wobjc-method-access -Wobjc-multiple-method-names -Werror=unguarded-availability -Werror=unguarded-availability-new -Werror=unsupported-availability-guard -fPIC -DQT_NO_LINKED_LIST -DQT_NO_JAVA_STYLE_ITERATORS -DQT_NO_FOREACH -DQT_DEPRECATED_WARNINGS -DQT_NO_NARROWING_CONVERSIONS_IN_CONNECT -DGL_SILENCE_DEPRECATION -DQT_NO_EXCEPTIONS -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_NO_DEBUG -DQT_PLUGIN -DQT_ACCESSIBILITY_SUPPORT_LIB -DQT_THEME_SUPPORT_LIB -DQT_FONTDATABASE_SUPPORT_LIB -DQT_GRAPHICS_SUPPORT_LIB -DQT_CLIPBOARD_SUPPORT_LIB -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I../../../../include -I../../../../include/QtAccessibilitySupport -I../../../../include/QtAccessibilitySupport/5.15.3 -I../../../../include/QtAccessibilitySupport/5.15.3/QtAccessibilitySupport -I../../../../include/QtThemeSupport -I../../../../include/QtThemeSupport/5.15.3 -I../../../../include/QtThemeSupport/5.15.3/QtThemeSupport -I../../../../include/QtFontDatabaseSupport -I../../../../include/QtFontDatabaseSupport/5.15.3 -I../../../../include/QtFontDatabaseSupport/5.15.3/QtFontDatabaseSupport -I../../../../include/QtGraphicsSupport -I../../../../include/QtGraphicsSupport/5.15.3 -I../../../../include/QtGraphicsSupport/5.15.3/QtGraphicsSupport -I../../../../include/QtPrintSupport/5.15.3 -I../../../../include/QtPrintSupport/5.15.3/QtPrintSupport -I../../../../include/QtWidgets/5.15.3 -I../../../../include/QtWidgets/5.15.3/QtWidgets -I../../../../include/QtGui/5.15.3 -I../../../../include/QtGui/5.15.3/QtGui -I../../../../include/QtClipboardSupport -I../../../../include/QtClipboardSupport/5.15.3 -I../../../../include/QtClipboardSupport/5.15.3/QtClipboardSupport -I../../../../include/QtPrintSupport -I../../../../include/QtWidgets -I../../../../include/QtGui -I../../../../include/QtCore/5.15.3 -I../../../../include/QtCore/5.15.3/QtCore -I../../../../include/QtCore -I.moc -I/nix/store/18lvdzpazfmms2zirfywcb2vbxcifzlg-apple-framework-OpenGL-11.0.0/Library/Frameworks/OpenGL.framework/Headers -I/nix/store/b6kwxmlxvh8sj113y58mn9rig80ph6w2-apple-framework-AGL-11.0.0/Library/Frameworks/AGL.framework/Headers -I/nix/store/kd41489lvqpw1xd6m59v84ankq2wyw8z-icu4c-71.1-dev/include -I/nix/store/4yp5bydplisyr67ckifm97cwpx892fmn-zlib-1.2.12-dev/include -I/nix/store/h7q0182hwhm8hkdszxkmgx9ydx8jnh89-libjpeg-turbo-2.1.3-dev/include -I/nix/store/8d8j8qqwd0zpm3vxq8840j6pf6ycs20r-harfbuzz-3.3.2-dev/include -I/nix/store/ifc8lb8fs584w3d6qwazvsxji6sk74sy-openssl-1.1.1o-dev/include -I../../../../mkspecs/macx-clang -o .obj/qcocoaapplication.o qcocoaapplication.mm
In file included from qcocoaapplication.mm:79:
In file included from ./qcocoawindow.h:52:
In file included from ./qnsview.h:44:
In file included from /nix/store/7lxi2a2b4l9nc42bqh6743q5qqndn3ka-apple-framework-MetalKit-11.0.0/Library/Frameworks/MetalKit.framework/Headers/MetalKit.h:10:
In file included from /nix/store/7lxi2a2b4l9nc42bqh6743q5qqndn3ka-apple-framework-MetalKit-11.0.0/Library/Frameworks/MetalKit.framework/Headers/MTKModel.h:11:
In file included from /nix/store/ixz1a9l0ili3b68jqwa80r20wgag3hsv-apple-framework-ModelIO-11.0.0/Library/Frameworks/ModelIO.framework/Headers/ModelIO.h:10:
In file included from /nix/store/ixz1a9l0ili3b68jqwa80r20wgag3hsv-apple-framework-ModelIO-11.0.0/Library/Frameworks/ModelIO.framework/Headers/MDLAsset.h:10:
In file included from /nix/store/ixz1a9l0ili3b68jqwa80r20wgag3hsv-apple-framework-ModelIO-11.0.0/Library/Frameworks/ModelIO.framework/Headers/MDLObject.h:9:
/nix/store/ixz1a9l0ili3b68jqwa80r20wgag3hsv-apple-framework-ModelIO-11.0.0/Library/Frameworks/ModelIO.framework/Headers/MDLTypes.h:13:10: fatal error: 'simd/simd.h' file not found
#include <simd/simd.h>
         ^~~~~~~~~~~~~
1 error generated.
make[4]: *** [Makefile:13374: .obj/qcocoaapplication.o] Error 1
1 error generated.
make[4]: *** [Makefile:11899: .obj/qcocoanativeinterface.o] Error 1
make[4]: Leaving directory '/private/tmp/nix-build-qtbase-5.15.3.drv-1/qtbase-ee7a89b/src/plugins/platforms/cocoa'
make[3]: *** [Makefile:102: sub-cocoa-make_first] Error 2
make[3]: Leaving directory '/private/tmp/nix-build-qtbase-5.15.3.drv-1/qtbase-ee7a89b/src/plugins/platforms'
make[2]: *** [Makefile:108: sub-platforms-make_first] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-qtbase-5.15.3.drv-1/qtbase-ee7a89b/src/plugins'
make[1]: *** [Makefile:727: sub-plugins-make_first] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-qtbase-5.15.3.drv-1/qtbase-ee7a89b/src'
make: *** [Makefile:54: sub-src-make_first] Error 2
error: builder for '/nix/store/8fa649bww1rg18x4skywxkhgj3qv91a5-qtbase-5.15.3.drv' failed with exit code 2;
       last 10 log lines:
       > 1 error generated.
       > make[4]: *** [Makefile:11899: .obj/qcocoanativeinterface.o] Error 1
       > make[4]: Leaving directory '/private/tmp/nix-build-qtbase-5.15.3.drv-1/qtbase-ee7a89b/src/plugins/platforms/cocoa'
       > make[3]: *** [Makefile:102: sub-cocoa-make_first] Error 2
       > make[3]: Leaving directory '/private/tmp/nix-build-qtbase-5.15.3.drv-1/qtbase-ee7a89b/src/plugins/platforms'
       > make[2]: *** [Makefile:108: sub-platforms-make_first] Error 2
       > make[2]: Leaving directory '/private/tmp/nix-build-qtbase-5.15.3.drv-1/qtbase-ee7a89b/src/plugins'
       > make[1]: *** [Makefile:727: sub-plugins-make_first] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-qtbase-5.15.3.drv-1/qtbase-ee7a89b/src'
       > make: *** [Makefile:54: sub-src-make_first] Error 2
       For full logs, run 'nix log /nix/store/8fa649bww1rg18x4skywxkhgj3qv91a5-qtbase-5.15.3.drv'.

```
### Additional context
I'm trying to fix qtbase build for aarch64-darwin and made some progress (at least I've fixed issue mentioned here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-5/modules/qtbase.nix#L369-L373 and find an work around for issue in https://github.com/NixOS/nixpkgs/issues/154203). But now I've faced with another one. It seems that clang didn't see `#include <simd/simd.h>`:
```
zaripov-kamil-x:~ zaripov-kamil$ nix-shell ./nixpkgs/ -A libsForQt515.qt5.qtbase

[nix-shell:~]$ cat test.cpp
#include <simd/simd.h>

int main() {}

[nix-shell:~]$ which clang++
/nix/store/kfgska9dig8chdi7r8qldzggsgm822v6-Toolchains/XcodeDefault.xctoolchain/bin/clang++

[nix-shell:~]$ clang++ test.cpp
test.cpp:1:10: fatal error: 'simd/simd.h' file not found
#include <simd/simd.h>
         ^~~~~~~~~~~~~
1 error generated.
[nix-shell:~]$ ls /nix/store/9ikwsr7i67smzq9icni3d4ppbiisgccd-MacOSX-SDK-11.0.0/usr/include/simd/simd.h
/nix/store/9ikwsr7i67smzq9icni3d4ppbiisgccd-MacOSX-SDK-11.0.0/usr/include/simd/simd.h
```
Full `clang++ -v test.cpp` output is [here](https://gist.github.com/tanshihaj/d105fe4301eae6ebcb34226f533d436f), and according to this output `clang++` don't have any `/nix/store/<hash>-MacOSX-SDK-11.0.0/usr/include` in include search path list.

At the same time system's `clang++` can find `simd/simd.h'`:
```
zaripov-kamil-x:~ zaripov-kamil$ which clang++
/usr/bin/clang++
zaripov-kamil-x:~ zaripov-kamil$ clang++ -v test.cpp
Apple clang version 13.0.0 (clang-1300.0.27.3)
Target: arm64-apple-darwin21.2.0
Thread model: posix
InstalledDir: /Library/Developer/CommandLineTools/usr/bin
 "/Library/Developer/CommandLineTools/usr/bin/clang" -cc1 -triple arm64-apple-macosx12.0.0 -Wundef-prefix=TARGET_OS_ -Wdeprecated-objc-isa-usage -Werror=deprecated-objc-isa-usage -Werror=implicit-function-declaration -emit-obj -mrelax-all --mrelax-relocations -disable-free -disable-llvm-verifier -discard-value-names -main-file-name test.cpp -mrelocation-model pic -pic-level 2 -mframe-pointer=non-leaf -fno-strict-return -fno-rounding-math -munwind-tables -target-sdk-version=12.1 -fvisibility-inlines-hidden-static-local-var -target-cpu apple-m1 -target-feature +v8.5a -target-feature +fp-armv8 -target-feature +neon -target-feature +crc -target-feature +crypto -target-feature +dotprod -target-feature +fp16fml -target-feature +ras -target-feature +lse -target-feature +rdm -target-feature +rcpc -target-feature +zcm -target-feature +zcz -target-feature +fullfp16 -target-feature +sm4 -target-feature +sha3 -target-feature +sha2 -target-feature +aes -target-abi darwinpcs -fallow-half-arguments-and-returns -debugger-tuning=lldb -target-linker-version 710.1 -v -resource-dir /Library/Developer/CommandLineTools/usr/lib/clang/13.0.0 -isysroot /Library/Developer/CommandLineTools/SDKs/MacOSX12.1.sdk -I/usr/local/include -stdlib=libc++ -internal-isystem /Library/Developer/CommandLineTools/SDKs/MacOSX12.1.sdk/usr/include/c++/v1 -internal-isystem /Library/Developer/CommandLineTools/SDKs/MacOSX12.1.sdk/usr/local/include -internal-isystem /Library/Developer/CommandLineTools/usr/lib/clang/13.0.0/include -internal-externc-isystem /Library/Developer/CommandLineTools/SDKs/MacOSX12.1.sdk/usr/include -internal-externc-isystem /Library/Developer/CommandLineTools/usr/include -Wno-reorder-init-list -Wno-implicit-int-float-conversion -Wno-c99-designator -Wno-final-dtor-non-final-class -Wno-extra-semi-stmt -Wno-misleading-indentation -Wno-quoted-include-in-framework-header -Wno-implicit-fallthrough -Wno-enum-enum-conversion -Wno-enum-float-conversion -Wno-elaborated-enum-base -fdeprecated-macro -fdebug-compilation-dir /Users/zaripov-kamil/Documents/code/tmp2 -ferror-limit 19 -stack-protector 1 -fstack-check -mdarwin-stkchk-strong-link -fblocks -fencode-extended-block-signature -fregister-global-dtors-with-atexit -fgnuc-version=4.2.1 -fcxx-exceptions -fexceptions -fmax-type-align=16 -fcommon -fcolor-diagnostics -clang-vendor-feature=+nullptrToBoolConversion -clang-vendor-feature=+messageToSelfInClassMethodIdReturnType -clang-vendor-feature=+disableInferNewAvailabilityFromInit -clang-vendor-feature=+disableNeonImmediateRangeCheck -clang-vendor-feature=+disableNonDependentMemberExprInCurrentInstantiation -fno-odr-hash-protocols -clang-vendor-feature=+revert09abecef7bbf -mllvm -disable-aligned-alloc-awareness=1 -mllvm -enable-dse-memoryssa=0 -o /var/folders/z2/bw_90gr13czf0jc_fcwmgnf9w9gj94/T/test-feb24e.o -x c++ test.cpp
clang -cc1 version 13.0.0 (clang-1300.0.27.3) default target arm64-apple-darwin21.2.0
ignoring nonexistent directory "/usr/local/include"
ignoring nonexistent directory "/Library/Developer/CommandLineTools/SDKs/MacOSX12.1.sdk/usr/local/include"
ignoring nonexistent directory "/Library/Developer/CommandLineTools/SDKs/MacOSX12.1.sdk/Library/Frameworks"
#include "..." search starts here:
#include <...> search starts here:
 /Library/Developer/CommandLineTools/SDKs/MacOSX12.1.sdk/usr/include/c++/v1
 /Library/Developer/CommandLineTools/usr/lib/clang/13.0.0/include
 /Library/Developer/CommandLineTools/SDKs/MacOSX12.1.sdk/usr/include
 /Library/Developer/CommandLineTools/usr/include
 /Library/Developer/CommandLineTools/SDKs/MacOSX12.1.sdk/System/Library/Frameworks (framework directory)
End of search list.
 "/Library/Developer/CommandLineTools/usr/bin/ld" -demangle -lto_library /Library/Developer/CommandLineTools/usr/lib/libLTO.dylib -no_deduplicate -dynamic -arch arm64 -platform_version macos 12.0.0 12.1 -syslibroot /Library/Developer/CommandLineTools/SDKs/MacOSX12.1.sdk -o a.out -L/usr/local/lib /var/folders/z2/bw_90gr13czf0jc_fcwmgnf9w9gj94/T/test-feb24e.o -lc++ -lSystem /Library/Developer/CommandLineTools/usr/lib/clang/13.0.0/lib/darwin/libclang_rt.osx.a
zaripov-kamil-x:~ zaripov-kamil$ echo $?
0
zaripov-kamil-x:tmp2 zaripov-kamil$ ls  /Library/Developer/CommandLineTools/SDKs/MacOSX12.1.sdk/usr/include/simd/simd.h
/Library/Developer/CommandLineTools/SDKs/MacOSX12.1.sdk/usr/include/simd/simd.h
```
I'm wondering how can I add SDK's usr/include into search path of `/nix/store/kfgska9dig8chdi7r8qldzggsgm822v6-Toolchains/XcodeDefault.xctoolchain/bin/clang++`? How it works on x86_64-darwing platform?

### Notify maintainers
@qknight @ttuegel @periklis @bkchr

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.2.0, macOS 12.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.1`
 - channels(root): `"nixpkgs"`
 - channels(zaripov-kamil): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174008
