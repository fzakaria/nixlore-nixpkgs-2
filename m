From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unar: linker failure
Date: Tue, 18 Oct 2022 02:31:42 +0000
Message-ID: <196513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196513
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:

1. build *unar* from `master`

### Build log
```console
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
error: 1 dependencies of derivation '/nix/store/nszyrfl6kiy6kyjk9v7xx81r2gizyc8z-unrar-wrapper-1.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qxkva67iqviyssiy030zw3l0dhps1x41-facetimehd-calibration-5.1.5769.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gxrfiki01xhqd7czs0mmj7m2al4rsvag-facetimehd-calibration-5.1.5769-xz.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j4g1j716fn8140v4bibr0pfr4hsiamw2-firmware.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lv9zf36z7f2a027nli4d8q3z5y1ny9zj-nixos-system-$HOSTNAME-22.11.20221018.dirty.drv' failed to build
```
Full build: https://paste.sr.ht/~toastal/9441bc823fb346d9867c42171c7ef4c0b20c3f63

### Notify maintainers

@peterhoeg

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.16, NixOS, 22.11 (Raccoon), 22.11.20221017.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(toastal): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196513
