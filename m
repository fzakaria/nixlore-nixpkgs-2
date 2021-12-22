From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mono fails to build on aarch64-darwin
Date: Wed, 22 Dec 2021 09:24:01 +0000
Message-ID: <151720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151720
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build ends up with

```
if test -w /private/tmp/nix-build-mono-6.12.0.122.drv-1/mono-6.12.0.122/mcs; then :; else chmod -R +w /private/tmp/nix-build-mono-6.12.0.122.drv-1/mono-6.12.0.122/mcs; fi
cd /private/tmp/nix-build-mono-6.12.0.122.drv-1/mono-6.12.0.122/mcs && make --no-print-directory -s NO_DIR_CHECK=1 PROFILES='binary_reference_assemblies net_4_x xbuild_12 xbuild_14              ' CC='clang' all-profiles
mkdir -p -- build/deps
/nix/store/7aqi1cxp0q594zl71c8fpkv7zjnzf6rw-bash-5.1-p12/bin/bash: line 1: mono: command not found
make[6]: *** [build/profiles/build.make:134: build/deps/basic-profile-check.exe] Error 127
*** The runtime 'mono' doesn't appear to be usable.
*** Trying the 'monolite-macos/1A5E0066-58DC-428A-B21C-0AD6CDAE2789' directory.
make[8]: *** [build/profiles/build.make:134: build/deps/basic-profile-check.exe] Segmentation fault: 11
*** The contents of your 'monolite-macos/1A5E0066-58DC-428A-B21C-0AD6CDAE2789' directory may be out-of-date
*** You may want to try 'make get-monolite-latest'
make[8]: *** [build/profiles/build.make:117: do-profile-check-monolite] Error 1
make[7]: *** [build/profiles/build.make:93: do-profile-check] Error 2
make[6]: *** [build/profiles/build.make:129: do-profile-check-monolite] Error 2
make[5]: *** [build/profiles/build.make:93: do-profile-check] Error 2
make[4]: *** [Makefile:58: profile-do--build--all] Error 2
make[3]: *** [Makefile:54: profiles-do--all] Error 2
make[2]: *** [Makefile:706: all-mcs] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-mono-6.12.0.122.drv-1/mono-6.12.0.122/runtime'
make[1]: *** [Makefile:601: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-mono-6.12.0.122.drv-1/mono-6.12.0.122'
make: *** [Makefile:529: all] Error 2
error: builder for '/nix/store/63g0r6i4gililac2ai7fnvac7b4kc1l8-mono-6.12.0.122.drv' failed with exit code 2
```

Full log: https://logs.nix.ci/?key=nixos/nixpkgs.151468&attempt_id=199e4e63-2c40-469e-8fe5-d8e8b73b5043

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151720
