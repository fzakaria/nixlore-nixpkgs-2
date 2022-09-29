From: "erosennin" <erosennin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jitsi-videobridge: add openssl to LD_LIBRARY_PATH
Date: Thu, 29 Sep 2022 22:05:29 +0000
Message-ID: <193590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193590
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jitsi Videobridge tries to load `libcrypto.so` at runtime to use hardware-accelerated AES implementation provided by OpenSSL. It currently fails because the library is not available:
```
Sep 28 14:30:54 localhost jitsi-videobridge2-start[2989]: WARNING: [66] JitsiOpenSslProvider.<clinit>#66: Unable to load jitsisrtp
Sep 28 14:30:54 localhost jitsi-videobridge2-start[2989]: java.lang.UnsatisfiedLinkError: /tmp/jna5834499288245935676.tmp: libcrypto.so.3: cannot open shared object file: No such file or directory
Sep 28 14:30:54 localhost jitsi-videobridge2-start[2989]:         at java.base/jdk.internal.loader.NativeLibraries.load(Native Method)
Sep 28 14:30:54 localhost jitsi-videobridge2-start[2989]:         at java.base/jdk.internal.loader.NativeLibraries$NativeLibraryImpl.open(NativeLibraries.java:388)
Sep 28 14:30:54 localhost jitsi-videobridge2-start[2989]:         at java.base/jdk.internal.loader.NativeLibraries.loadLibrary(NativeLibraries.java:232)
Sep 28 14:30:54 localhost jitsi-videobridge2-start[2989]:         at java.base/jdk.internal.loader.NativeLibraries.loadLibrary(NativeLibraries.java:174)
Sep 28 14:30:54 localhost jitsi-videobridge2-start[2989]:         at java.base/java.lang.ClassLoader.loadLibrary(ClassLoader.java:2389)
Sep 28 14:30:54 localhost jitsi-videobridge2-start[2989]:         at java.base/java.lang.Runtime.load0(Runtime.java:755)
Sep 28 14:30:54 localhost jitsi-videobridge2-start[2989]:         at java.base/java.lang.System.load(System.java:1953)
Sep 28 14:30:54 localhost jitsi-videobridge2-start[2989]:         at org.jitsi.utils.JNIUtils.loadLibrary(JNIUtils.java:99)
Sep 28 14:30:54 localhost jitsi-videobridge2-start[2989]:         at org.jitsi.utils.JNIUtils.loadLibrary(JNIUtils.java:38)
Sep 28 14:30:54 localhost jitsi-videobridge2-start[2989]:         at org.jitsi.srtp.crypto.JitsiOpenSslProvider.<clinit>(JitsiOpenSslProvider.java:48)
Sep 28 14:30:54 localhost jitsi-videobridge2-start[2989]:         at org.jitsi.srtp.crypto.Aes$OpenSSLCipherFactory.<init>(Aes.java:751)
<...>
Sep 28 14:30:54 localhost jitsi-videobridge2-start[2989]: WARNING: [66] Aes.benchmark#358: Chosen factory class "OpenSSL" not working for AES/GCM/NoPadding: No such algorithm: AES/GCM/NoPadding
Sep 28 14:30:55 localhost jitsi-videobridge2-start[2989]: INFO: [66] Aes.benchmark#367: AES benchmark (of execution times expressed in nanoseconds): SunJCE 8610, BouncyCastle 18438 for AES/GCM/NoPadding
Sep 28 14:30:55 localhost jitsi-videobridge2-start[2989]: INFO: [66] Aes.createCipher#433: Will employ AES implemented by SunJCE for AES/GCM/NoPadding.

```
With this PR the library can be loaded successfully:
```
Sep 28 14:46:32 localhost jitsi-videobridge2-start[3680]: INFO: [67] JitsiOpenSslProvider.<clinit>#52: jitsisrtp successfully loaded for OpenSSL 3
Sep 28 14:46:32 localhost jitsi-videobridge2-start[3680]: INFO: [67] Aes.createCipher#433: Will employ AES implemented by OpenSSL for AES/GCM/NoPadding.
```
###### Description of changes

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/193590
base-commit: a5b65f81919de8becebb2c5797c54b80d9f0afbe
