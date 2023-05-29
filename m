From: "patwid" <patwid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains.idea-ultimate: add linux-aarch64 support
Date: Mon, 29 May 2023 10:08:33 +0000
Message-ID: <234769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234769
X-GitHub-Login: patwid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Add support for linux-aarch64 to jetbrains.idea-ultimate.
 
### Steps To Reproduce
```
$ NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 NIXPKGS_ALLOW_UNFREE=1 nix shell nixpkgs#jetbrains.idea-ultimate --impure

error: builder for '/nix/store/cn5npxy41r2gxky19n3ppr14c7gywadp-jcef-jetbrains.drv' failed with exit code 1;
       last 10 log lines:
       > g++: error: unrecognized command-line option '-m64'
       > [7/257] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/base/cef_callback_internal.cc.o
       > FAILED: libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/base/cef_callback_internal.cc.o
       > /nix/store/fsn9mccnjinl212ypa3rx8b8647s9klh-gcc-wrapper-12.2.0/bin/g++ -DCEF_USE_SANDBOX -DNDEBUG -DWRAPPING_CEF_SHARED -D_FILE_OFFSET_BITS=64 -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -I/build/source/third_party/cef/cef_binary_104.4.26+g4180781+chromium-104.0.5112.102_linux64_minimal -O3 -DNDEBUG -fno-strict-aliasing -fPIC -fstack-protector -funwind-tables -fvisibility=hidden --param=ssp-buffer-size=4 -pipe -pthread -Wall -Werror -Wno-missing-field-initializers -Wno-unused-parameter -Wno-error=comment -Wno-comment -Wno-deprecated-declarations -m64 -march=x86-64 -fno-exceptions -fno-rtti -fno-threadsafe-statics -fvisibility-inlines-hidden -std=c++14 -Wsign-compare -Wno-undefined-var-template -Wno-literal-suffix -Wno-narrowing -Wno-attributes -O2 -fdata-sections -ffunction-sections -fno-ident -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -MD -MT libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/base/cef_callback_internal.cc.o -MF libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/base/cef_callback_internal.cc.o.d -o libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/base/cef_callback_internal.cc.o -c /build/source/third_party/cef/cef_binary_104.4.26+g4180781+chromium-104.0.5112.102_linux64_minimal/libcef_dll/base/cef_callback_internal.cc
       > g++: error: unrecognized command-line option '-m64'
       > [8/257] Building CXX object libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/base/cef_lock_impl.cc.o
       > FAILED: libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/base/cef_lock_impl.cc.o
       > /nix/store/fsn9mccnjinl212ypa3rx8b8647s9klh-gcc-wrapper-12.2.0/bin/g++ -DCEF_USE_SANDBOX -DNDEBUG -DWRAPPING_CEF_SHARED -D_FILE_OFFSET_BITS=64 -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -I/build/source/third_party/cef/cef_binary_104.4.26+g4180781+chromium-104.0.5112.102_linux64_minimal -O3 -DNDEBUG -fno-strict-aliasing -fPIC -fstack-protector -funwind-tables -fvisibility=hidden --param=ssp-buffer-size=4 -pipe -pthread -Wall -Werror -Wno-missing-field-initializers -Wno-unused-parameter -Wno-error=comment -Wno-comment -Wno-deprecated-declarations -m64 -march=x86-64 -fno-exceptions -fno-rtti -fno-threadsafe-statics -fvisibility-inlines-hidden -std=c++14 -Wsign-compare -Wno-undefined-var-template -Wno-literal-suffix -Wno-narrowing -Wno-attributes -O2 -fdata-sections -ffunction-sections -fno-ident -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -MD -MT libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/base/cef_lock_impl.cc.o -MF libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/base/cef_lock_impl.cc.o.d -o libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/base/cef_lock_impl.cc.o -c /build/source/third_party/cef/cef_binary_104.4.26+g4180781+chromium-104.0.5112.102_linux64_minimal/libcef_dll/base/cef_lock_impl.cc
       > g++: error: unrecognized command-line option '-m64'
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/cn5npxy41r2gxky19n3ppr14c7gywadp-jcef-jetbrains.drv'.
error: 1 dependencies of derivation '/nix/store/7r3wqr80irlz2ibyclnr01fahyljzxnx-jetbrains-jdk-jcef-17.0.6-b829.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rg4iwhpa38jarzjyv0lk4c4mchwgbkxz-idea-ultimate-2023.1.1.drv' failed to build
```

### Expected behavior
Intellij Idea Ultimate runs on linux-aarch64.

### Additional context
If I interpret the package build of the AUR correctly, it should be possible to support linux-aarch64 by replacing the jbr with the jbr for aarch64 and replacing the fsnotifier with a patched one as well:

* pkgbuild: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=intellij-idea-ultimate-edition
* jbr: https://cache-redirector.jetbrains.com/intellij-jbr/jbr-17.0.6-linux-aarch64-b469.82.tar.gz
* fsnotifier: https://github.com/JetBrains/intellij-community/raw/master/bin/linux/aarch64/fsnotifier

Probably, we also want to set the following vm options (for gpu acceleration when using asahi-edge with the expiremental gpu driver support): https://github.com/AsahiLinux/linux/issues/73#issuecomment-1344680802

### Notify maintainers
@edwtjo 
@gytis-ivaskevicius 
@steinybot 
@AnatolyPopov 

### Metadata
```console
$ nix run nixpkgs#nix-info -- -m
 - system: `"aarch64-linux"`
 - host os: `Linux 6.2.0-asahi, NixOS, 23.05 (Stoat), 23.05.20230505.3e31380`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"apple-silicon-support, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/234769
