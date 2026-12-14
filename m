From: "Yoshihara-git" <Yoshihara-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zoom-us: add libice to the FHS environment
Date: Mon, 14 Dec 2026 00:49:30 +0000
Message-ID: <602142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602142
X-GitHub-Login: Yoshihara-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zoom's 3D avatars never render on NixOS: picking an avatar in Settings → Background & Effects → Avatars shows nothing, with no error in the UI or in `~/.zoom/logs`.

`/opt/zoom/libdvf.so`, which `aomhost` loads to render avatars, has `libICE.so.6` in its `DT_NEEDED`. The FHS environment ships `libsm` but not `libice`, so `/usr/lib64/libICE.so.6` is missing and `libdvf.so` fails to load. libSM itself works because its RUNPATH points at libice in the store, but that doesn't help binaries that need libICE directly.

This adds `pkgs.libice` to `linuxGetDependencies`.

Testing:
- Built `zoom-us` from master (1bf774223f81) with this change: `libICE.so.6` is now in the fhsenv rootfs, and every `DT_NEEDED` entry of `libdvf.so` resolves there.
- On NixOS 26.11 with zoom-us 7.2.5.6661, the equivalent `zoom-us.override { targetPkgs = ps: [ ps.libice ]; }` makes avatars render; without it they don't.

## Things done

- Built on platform:
  - [x] x86_64-linux
- [x] Tested, as applicable: launched Zoom and confirmed avatars render (via the override above on 26.11)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602142
base-commit: c5b0f936c6ceeaa9c45b8115afa5825705537c27
