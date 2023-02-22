From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `pkgsCross.aarch64-multiplatform.jdk11.override { enableGnome2 = false; }`
Date: Wed, 22 Feb 2023 15:30:19 +0000
Message-ID: <217703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217703
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Checkout origin/master (at the time of writing: 37d6221c0fe17376f364d6ba0ba803844375de15)
2. Inside `nix repl`:
    * `:l .`
    * `:b pkgsCross.aarch64-multiplatform.jdk11.override { enableGnome2 = false; }` 

### Build log

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/wh3s6ba9m9par4y0chhbygw2a2zq7cl3-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/881pcwinv35z9f6c5max2m7il0sxvg3n-fix-java-home-jdk10.patch
patching file src/hotspot/os/linux/os_linux.cpp
Hunk #1 succeeded at 2792 with fuzz 2 (offset 522 lines).
applying patch /nix/store/3zfcang88j3y15viz1b4c83dwxpl9ps6-read-truststore-from-env-jdk10.patch
patching file src/java.base/share/classes/sun/security/ssl/TrustStoreManager.java
Hunk #1 succeeded at 67 (offset -4 lines).
Hunk #2 succeeded at 131 (offset -2 lines).
Hunk #3 succeeded at 144 (offset -2 lines).
applying patch /nix/store/08307j5x1ip16s0b0nik01i77pz6zch1-currency-date-range-jdk10.patch
patching file make/jdk/src/classes/build/tools/generatecurrencydata/GenerateCurrencyData.java
Hunk #1 succeeded at 284 (offset 3 lines).
applying patch /nix/store/k2iimd82yz4b5w7l6g38jmmndamslc03-increase-javadoc-heap.patch
patching file make/Docs.gmk
Hunk #1 succeeded at 266 (offset -8 lines).
applying patch /nix/store/876j1l77kfgkgkc7zyp5w78ia6ss0rs4-fix-library-path-jdk11.patch
patching file src/hotspot/os/linux/os_linux.cpp
Hunk #1 succeeded at 428 (offset 11 lines).
Hunk #2 succeeded at 501 (offset 11 lines).
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./make/autoconf/build-aux/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./make/autoconf/build-aux/config.guess
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
configure flags: --prefix=/nix/store/69cb33mhhh4r86b8jdqvy5qjj2hry79r-openjdk-aarch64-unknown-linux-gnu-11.0.17+8 --bindir=/nix/store/69cb33mhhh4r86b8jdqvy5qjj2hry79r-openjdk-aarch64-unknown-linux-gnu-11.0.17+8/bin --sbindir=/nix/store/69cb33mhhh4r86b8jdqvy5qjj2hry79r-openjdk-aarch64-unknown-linux-gnu-11.0.17+8/sbin --includedir=/nix/store/69cb33mhhh4r86b8jdqvy5qjj2hry79r-openjdk-aarch64-unknown-linux-gnu-11.0.17+8/include --oldincludedir=/nix/store/69cb33mhhh4r86b8jdqvy5qjj2hry79r-openjdk-aarch64-unknown-linux-gnu-11.0.17+8/include --mandir=/nix/store/69cb33mhhh4r86b8jdqvy5qjj2hry79r-openjdk-aarch64-unknown-linux-gnu-11.0.17+8/share/man --infodir=/nix/store/69cb33mhhh4r86b8jdqvy5qjj2hry79r-openjdk-aarch64-unknown-linux-gnu-11.0.17+8/share/info --docdir=/nix/store/69cb33mhhh4r86b8jdqvy5qjj2hry79r-openjdk-aarch64-unknown-linux-gnu-11.0.17+8/share/doc/openjdk-aarch64-unknown-linux-gnu --libdir=/nix/store/69cb33mhhh4r86b8jdqvy5qjj2hry79r-openjdk-aarch64-unknown-linux-gnu-11.0.17+8/lib --libexecdir=/nix/store/69cb33mhhh4r86b8jdqvy5qjj2hry79r-openjdk-aarch64-unknown-linux-gnu-11.0.17+8/libexec --localedir=/nix/store/69cb33mhhh4r86b8jdqvy5qjj2hry79r-openjdk-aarch64-unknown-linux-gnu-11.0.17+8/share/locale --with-boot-jdk=/nix/store/ijr3q1yzvsshfpsypxibjvbwzms0n5mg-adoptopenjdk-hotspot-bin-aarch64-unknown-linux-gnu-11.0.14 --with-version-pre= --enable-unlimited-crypto --with-native-debug-symbols=internal --with-freetype=system --with-harfbuzz=system --with-libjpeg=system --with-giflib=system --with-libpng=system --with-zlib=system --with-lcms=system --with-stdc++lib=dynamic --disable-warnings-as-errors --build=x86_64-unknown-linux-gnu --host=aarch64-unknown-linux-gnu
Runnable configure script is not present
Generating runnable configure script at /build/source/build/.configure-support/generated-configure.sh

Autoconf is not found on the PATH, and AUTOCONF is not set.
You need autoconf to be able to generate a runnable configure script.
Error: Cannot find autoconf
```

### Additional context

N/A

### Notify maintainers

@edwtjo @asbachb

### Metadata

This is with nixpkgs master 37d6221c0fe17376f364d6ba0ba803844375de15.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217703
