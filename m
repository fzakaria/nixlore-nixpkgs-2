From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `reanimate-svg` Haskell package is broken due to failing tests
Date: Sat, 01 Jan 2022 15:37:36 +0000
Message-ID: <153078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153078
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `reanimate-svg` package, which is transitively used by https://reanimate.github.io, fails to build in latest Nixpkgs. Reproducible on both macOS and Linux.

### Steps To Reproduce

Run `bin/run` or `nix build` on https://github.com/srid/anima/tree/14896ecd098706f4ae4d0850d0a39e1b270ff408

### Screenshots
https://user-images.githubusercontent.com/3998/147854118-aa89c74b-f03d-48f0-aa0e-8a961a6c23a9.png

### Additional context
```
error: builder for '/nix/store/6daxcs1kr7cchqn7js047vgf33ngjxgj-reanimate-svg-0.13.0.1.drv' failed with exit code 1;
       last 10 log lines:
       >       Exception: rsvg-convert: startProcess: posix_spawnp: illegal operation (Inappropriate ioctl for device) (expected failure)
       >     types-dom-svgstringlist-01-f:    FAIL (expected)
       >       Exception: rsvg-convert: startProcess: posix_spawnp: illegal operation (Inappropriate ioctl for device) (expected failure)
       >     types-dom-svgtransformable-01-f: FAIL (expected)
       >       Exception: rsvg-convert: startProcess: posix_spawnp: illegal operation (Inappropriate ioctl for device) (expected failure)
       >
       > 252 out of 504 tests failed (0.53s)
       > Test suite w3c-spec: FAIL
       > Test suite logged to: dist/test/reanimate-svg-0.13.0.1-w3c-spec.log
       > 0 of 1 test suites (0 of 1 test cases) passed.
       For full logs, run 'nix log /nix/store/6daxcs1kr7cchqn7js047vgf33ngjxgj-reanimate-svg-0.13.0.1.drv'.
```
### Notify maintainers

### Metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.2.0, macOS 12.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5.1`
 - channels(srid): `"darwin"`
 - channels(root): `"nixpkgs-21.11pre333180.98747f27ecf"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153078
