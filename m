From: "niknetniko" <niknetniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build `chromiumDev`
Date: Wed, 12 Oct 2022 07:06:04 +0000
Message-ID: <195631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195631
X-GitHub-Login: niknetniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `chromiumDev`

### Build log
```console
$ nix shell nixpkgs#chromiumDev
error: builder for '/nix/store/qzgg6zbd54v14xqhvgm96zjrw0has4s1-chromium-unwrapped-108.0.5327.0.drv' failed with exit code 1;
      last 10 log lines:
      > Current dir: /build/chromium-108.0.5327.0/out/Release/
      > Command: python3 /build/chromium-108.0.5327.0/tools/clang/scripts/update.py --print-revision --verify-version=16.0.0
      > Returned 1 and printed out:
      >
      > The expected clang version is llvmorg-16-init-5189-gbfcd536a-1 but the actual version is
      > Did you run "gclient sync"?
      >
      > See //build/config/BUILDCONFIG.gn:347:3: which caused the file to be included.
      >   "//build/config/compiler:thinlto_optimize_default",
      >   ^-------------------------------------------------
      For full logs, run 'nix log /nix/store/qzgg6zbd54v14xqhvgm96zjrw0has4s1-chromium-unwrapped-108.0.5327.0.drv'.
error: 1 dependencies of derivation '/nix/store/iv4szff695ksvg33zchs8s2vyn1fncbf-chromium-dev-108.0.5327.0.drv' failed to build
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

@primeos @thefloweringash

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.0, NixOS, 22.11 (Raccoon), 22.11.20221008.c592415`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(niko): `"android-nixpkgs"`
 - channels(root): `"android, nix-ld, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195631
