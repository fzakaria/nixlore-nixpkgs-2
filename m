From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Be more careful with -idirafter and libSystem on darwin platform
Date: Tue, 06 Sep 2022 13:08:01 +0000
Message-ID: <190005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190005
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Currently `cc` from stdenv for darwin platform puts `libSystem` dependency _after_ user-defined `-idirafter` include paths while system's clang didn't:
```console
[zaripov-kamil@zaripov-kamil-x:~]$ nix-shell '<nixpkgs>' -A hello

[nix-shell:~]$ touch test.h

[nix-shell:~]$ cc -E -v -idirafter . test.h -o /dev/null
...
 "/nix/store/pf675gf1xkqijv8h59h6affv53i1z71d-clang-11.1.0/bin/clang-11" -cc1 -triple arm64-apple-macosx11.0.0 -Wundef-prefix=TARGET_OS_ -Werror=undef-prefix -Wdeprecated-objc-isa-usage -Werror=deprecated-objc-isa-usage -E -disable-free -disable-llvm-verifier -discard-value-names -main-file-name test.h -mrelocation-model pic -pic-level 2 -mframe-pointer=non-leaf -fno-rounding-math -munwind-tables -fcompatibility-qualified-id-block-type-checking -target-cpu apple-a13 -target-feature +v8.3a -target-feature +crypto -target-feature +crc -target-feature +fullfp16 -target-feature +lse -target-feature +neon -target-feature +ras -target-feature +rdm -target-feature +rcpc -target-feature +zcm -target-feature +zcz -target-feature +sha2 -target-feature +aes -target-abi darwinpcs -fallow-half-arguments-and-returns -debugger-tuning=lldb -target-linker-version 530 -v -nostdsysteminc -resource-dir /nix/store/griqc100a3gc6b2z1ydx5zh97zmqbnvi-clang-wrapper-11.1.0/resource-root -idirafter . -idirafter /nix/store/amkqyy3v347mkdd9x1116nawinnc1r3j-libSystem-11.0.0/include -isystem /nix/store/kyn5bmsxnajjbqzkbsf84sxya9z4rpa1-libcxx-11.1.0-dev/include -isystem /nix/store/fwlq9arynfkcqfpkwcrzaja40wflvp14-libcxxabi-11.1.0-dev/include -iframework /nix/store/y5cp9q9h6p80mzbsijs00zxpi7g0lc9d-apple-framework-CoreFoundation-11.0.0/Library/Frameworks -isystem /nix/store/c8aj6kzv5h7c5vympiy7l1p3aw626yqy-libobjc-11.0.0/include -isystem /nix/store/kyn5bmsxnajjbqzkbsf84sxya9z4rpa1-libcxx-11.1.0-dev/include -isystem /nix/store/fwlq9arynfkcqfpkwcrzaja40wflvp14-libcxxabi-11.1.0-dev/include -iframework /nix/store/y5cp9q9h6p80mzbsijs00zxpi7g0lc9d-apple-framework-CoreFoundation-11.0.0/Library/Frameworks -isystem /nix/store/c8aj6kzv5h7c5vympiy7l1p3aw626yqy-libobjc-11.0.0/include -D _FORTIFY_SOURCE=2 -internal-isystem /nix/store/griqc100a3gc6b2z1ydx5zh97zmqbnvi-clang-wrapper-11.1.0/resource-root/include -O2 -Wformat -Wformat-security -Werror=format-security -fdebug-compilation-dir /Users/zaripov-kamil -ferror-limit 19 -fwrapv -stack-protector 2 -stack-protector-buffer-size 4 -fblocks -fencode-extended-block-signature -fregister-global-dtors-with-atexit -fgnuc-version=4.2.1 -fmax-type-align=16 -fcolor-diagnostics -vectorize-loops -vectorize-slp -o /dev/null -x c-header test.h
clang -cc1 version 11.1.0 based upon LLVM 11.1.0 default target aarch64-apple-darwin21.2.0
ignoring duplicate directory "/nix/store/kyn5bmsxnajjbqzkbsf84sxya9z4rpa1-libcxx-11.1.0-dev/include"
ignoring duplicate directory "/nix/store/fwlq9arynfkcqfpkwcrzaja40wflvp14-libcxxabi-11.1.0-dev/include"
ignoring duplicate directory "/nix/store/c8aj6kzv5h7c5vympiy7l1p3aw626yqy-libobjc-11.0.0/include"
ignoring duplicate directory "/nix/store/y5cp9q9h6p80mzbsijs00zxpi7g0lc9d-apple-framework-CoreFoundation-11.0.0/Library/Frameworks"
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/kyn5bmsxnajjbqzkbsf84sxya9z4rpa1-libcxx-11.1.0-dev/include
 /nix/store/fwlq9arynfkcqfpkwcrzaja40wflvp14-libcxxabi-11.1.0-dev/include
 /nix/store/c8aj6kzv5h7c5vympiy7l1p3aw626yqy-libobjc-11.0.0/include
 /nix/store/y5cp9q9h6p80mzbsijs00zxpi7g0lc9d-apple-framework-CoreFoundation-11.0.0/Library/Frameworks (framework directory)
 /nix/store/griqc100a3gc6b2z1ydx5zh97zmqbnvi-clang-wrapper-11.1.0/resource-root/include
 .
 /nix/store/amkqyy3v347mkdd9x1116nawinnc1r3j-libSystem-11.0.0/include
End of search list.

[nix-shell:~]$ /usr/bin/clang -E -v -idirafter . test.h -o /dev/null
...
 "/Library/Developer/CommandLineTools/usr/bin/clang" -cc1 -triple arm64-apple-macosx11.0.0 -Wundef-prefix=TARGET_OS_ -Wdeprecated-objc-isa-usage -Werror=deprecated-objc-isa-usage -Werror=implicit-function-declaration -E -disable-free -disable-llvm-verifier -discard-value-names -main-file-name test.h -mrelocation-model pic -pic-level 2 -mframe-pointer=non-leaf -fno-strict-return -fno-rounding-math -munwind-tables -target-sdk-version=12.1 -fvisibility-inlines-hidden-static-local-var -target-cpu apple-m1 -target-feature +v8.5a -target-feature +fp-armv8 -target-feature +neon -target-feature +crc -target-feature +crypto -target-feature +dotprod -target-feature +fp16fml -target-feature +ras -target-feature +lse -target-feature +rdm -target-feature +rcpc -target-feature +zcm -target-feature +zcz -target-feature +fullfp16 -target-feature +sm4 -target-feature +sha3 -target-feature +sha2 -target-feature +aes -target-abi darwinpcs -fallow-half-arguments-and-returns -debugger-tuning=lldb -target-linker-version 710.1 -v -resource-dir /Library/Developer/CommandLineTools/usr/lib/clang/13.0.0 -idirafter . -isysroot /Library/Developer/CommandLineTools/SDKs/MacOSX12.1.sdk -I/usr/local/include -internal-isystem /Library/Developer/CommandLineTools/SDKs/MacOSX12.1.sdk/usr/local/include -internal-isystem /Library/Developer/CommandLineTools/usr/lib/clang/13.0.0/include -internal-externc-isystem /Library/Developer/CommandLineTools/SDKs/MacOSX12.1.sdk/usr/include -internal-externc-isystem /Library/Developer/CommandLineTools/usr/include -Wno-reorder-init-list -Wno-implicit-int-float-conversion -Wno-c99-designator -Wno-final-dtor-non-final-class -Wno-extra-semi-stmt -Wno-misleading-indentation -Wno-quoted-include-in-framework-header -Wno-implicit-fallthrough -Wno-enum-enum-conversion -Wno-enum-float-conversion -Wno-elaborated-enum-base -fdebug-compilation-dir /Users/zaripov-kamil -ferror-limit 19 -stack-protector 1 -fstack-check -mdarwin-stkchk-strong-link -fblocks -fencode-extended-block-signature -fregister-global-dtors-with-atexit -fgnuc-version=4.2.1 -fmax-type-align=16 -fcommon -fcolor-diagnostics -clang-vendor-feature=+nullptrToBoolConversion -clang-vendor-feature=+messageToSelfInClassMethodIdReturnType -clang-vendor-feature=+disableInferNewAvailabilityFromInit -clang-vendor-feature=+disableNeonImmediateRangeCheck -clang-vendor-feature=+disableNonDependentMemberExprInCurrentInstantiation -fno-odr-hash-protocols -clang-vendor-feature=+revert09abecef7bbf -mllvm -disable-aligned-alloc-awareness=1 -mllvm -enable-dse-memoryssa=0 -o /dev/null -x c-header test.h
clang -cc1 version 13.0.0 (clang-1300.0.27.3) default target arm64-apple-darwin21.2.0
ignoring nonexistent directory "/usr/local/include"
ignoring nonexistent directory "/Library/Developer/CommandLineTools/SDKs/MacOSX12.1.sdk/usr/local/include"
ignoring nonexistent directory "/Library/Developer/CommandLineTools/SDKs/MacOSX12.1.sdk/Library/Frameworks"
#include "..." search starts here:
#include <...> search starts here:
 /Library/Developer/CommandLineTools/usr/lib/clang/13.0.0/include
 /Library/Developer/CommandLineTools/SDKs/MacOSX12.1.sdk/usr/include
 /Library/Developer/CommandLineTools/usr/include
 /Library/Developer/CommandLineTools/SDKs/MacOSX12.1.sdk/System/Library/Frameworks (framework directory)
 .
End of search list.
```
This can be an issue when project have header files with the same name as libc have, and they on purpose use `-idirafter` argument:
```console
[nix-shell:~]$ echo 'typedef int defenetely_not_system_error_t;' > errno.h
[nix-shell:~]$ echo '#include <errno.h>' > test.h
[nix-shell:~]$ cc -E -idirafter . test.h -o -
# 1 "test.h"
...
# 1 "./errno.h" 1 3
typedef int defenetely_not_system_error_t;
[nix-shell:~]$ /usr/bin/clang -E -idirafter . test.h -o -
# 1 "test.h"
...
# 1 "/Library/Developer/CommandLineTools/SDKs/MacOSX12.1.sdk/usr/include/errno.h" 1 3 4
...
typedef int errno_t;
```
Real live example is u-boot which wants to include here https://github.com/u-boot/u-boot/blob/v2022.07/include/compiler.h#L23 `errno.h` from libc but in fact include this one https://github.com/u-boot/u-boot/blob/v2022.07/include/errno.h.

I've tried to find where `-idirafter ...libSystem...` defines for wrapped clang in nixpkgs, but failed since logic here is too complicated for me. Closest place I find is here https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L191 in `extraAfter` variable.

P. S.
I can see (kind of) same issue with wrapped gcc on linux platform:
```
[nix-shell:~]# cc -E -v -idirafter . test.h -o /dev/null
...
COLLECT_GCC_OPTIONS='-fPIC' '-Wformat=1' '-Wformat-security' '-Werror=format-security' '-fstack-protector-strong' '--param=ssp-buffer-size=4' '-O2' '-D' '_FORTIFY_SOURCE=2' '-fno-strict-overflow' '-E' '-v' '-idirafter' '.' '-o' '/dev/null' '-B' '/nix/store/lxpdbaazqd2s79jx6lngr8nak2rjdaq1-glibc-2.34-210/lib/' '-idirafter' '/nix/store/k3d8wqlsnmm5270zd19cbs26g7wifxj6-glibc-2.34-210-dev/include' '-idirafter' '/nix/store/2lr0fc0ak8rwj0k8n3shcyz1hz63wzma-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-gnu/11.3.0/include-fixed' '-B' '/nix/store/pnqyyr621w93zqb550q5889b1ri1qah5-gcc-11.3.0-lib/lib' '-B' '/nix/store/yzs8390walgk2rwl6i5li2g672hdn0kv-gcc-wrapper-11.3.0/bin/' '-frandom-seed=cd29j7magx' '-mtune=generic' '-march=x86-64' '-fcommon'
 /nix/store/2lr0fc0ak8rwj0k8n3shcyz1hz63wzma-gcc-11.3.0/libexec/gcc/x86_64-unknown-linux-gnu/11.3.0/cc1 -E -quiet -v -D _FORTIFY_SOURCE=2 -idirafter . -idirafter /nix/store/k3d8wqlsnmm5270zd19cbs26g7wifxj6-glibc-2.34-210-dev/include -idirafter /nix/store/2lr0fc0ak8rwj0k8n3shcyz1hz63wzma-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-gnu/11.3.0/include-fixed test.h -o /dev/null -mtune=generic -march=x86-64 -Wformat=1 -Wformat-security -Werror=format-security -fPIC -fstack-protector-strong -fno-strict-overflow -frandom-seed=cd29j7magx -fcommon -O2 -dumpbase test.h -dumpbase-ext .h
...
ignoring duplicate directory "/nix/store/k3d8wqlsnmm5270zd19cbs26g7wifxj6-glibc-2.34-210-dev/include"
...
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/2lr0fc0ak8rwj0k8n3shcyz1hz63wzma-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-gnu/11.3.0/include
 /nix/store/2lr0fc0ak8rwj0k8n3shcyz1hz63wzma-gcc-11.3.0/include
 /nix/store/2lr0fc0ak8rwj0k8n3shcyz1hz63wzma-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-gnu/11.3.0/include-fixed
 /nix/store/k3d8wqlsnmm5270zd19cbs26g7wifxj6-glibc-2.34-210-dev/include
 .
End of search list.
```
As we can see on linux the wrapper script also set `-idirafter /nix/store/...-glibc...` _after_ `-idirafter .` but in result dir search order `/nix/store/...-glibc...` is _before_  `.`. It seems that `/nix/store/...-glibc...` defined in some other way and `-idirafter /nix/store/...-glibc...` just ignored 🤦 😞 . Due to that uboot on linux platform builds fine.

### Expected behavior
I expect that `cc` from nixpkgs have the same behavior as the system compiler.

### Metadata
```console
[zaripov-kamil@zaripov-kamil-x:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.2.0, macOS 12.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixpkgs"`
 - channels(zaripov-kamil): `"darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190005
