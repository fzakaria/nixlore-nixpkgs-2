From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: compiler-rt for armv6 (pkgsCross.raspberryPi)
Date: Fri, 31 Mar 2023 00:52:24 +0000
Message-ID: <223996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223996
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix develop .#pkgsCross.raspberryPi.clang` (on an x86_64-linux builder)

### Build log

```
In file included from /tmp/nix-build-compiler-rt-libc-armv6l-unknown-linux-gnueabihf-11.1.0.drv-0/compiler-rt-11.1.0.src/lib/xray/xray_trampoline_arm.S:1:
/tmp/nix-build-compiler-rt-libc-armv6l-unknown-linux-gnueabihf-11.1.0.drv-0/compiler-rt-11.1.0.src/lib/xray/../builtins/assembly.h:129:2: error: #error only supported on ARMv6+
  129 | #error only supported on ARMv6+
      |  ^~~~~
make[2]: *** [lib/xray/CMakeFiles/RTXray.armhf.dir/build.make:173: lib/xray/CMakeFiles/RTXray.armhf.dir/xray_trampoline_arm.S.o] Error 1
```

Full log: https://gist.github.com/eliasnaur/f387f90623a8da5d6203dcee118655f9

note that the error contradicts the raspberryPi target,

https://github.com/NixOS/nixpkgs/blob/a5bcb6e77a0d579d4792049461b52f74e77f065d/lib/systems/platforms.nix#L204

that specifies `arch = "armv6"`

### Additional context

At commit `06c40b74980d67309330a04442ae7498857aa682`, latest `master` as of this writing.

### Notify maintainers

Kindly CC'ing @lopsided98, the author of  https://github.com/NixOS/nixpkgs/pull/205176 which is the closest PR I'm aware of.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223996
