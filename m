From: "erikkrieg" <erikkrieg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: po4a on Darwin
Date: Thu, 08 Jun 2023 01:32:44 +0000
Message-ID: <236560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236560
X-GitHub-Login: erikkrieg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior (on MacOS):
1. Update unstable channel: `nix-channel --update`
2. Run: `nix-build '<unstable>' -A util-linux`

The failure actually takes several minutes and has thousands of lines of logs.

### Build log

Logs are in this gist: https://gist.github.com/erikkrieg/9b8f990b19529f45e843c32a3c86d3fa

### Additional context

I first encountered the error after trying to update the (unstable) nixpkgs input in the flake I use to configure my darwin hosts.

This is the change to my nixpkgs input:
```
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/b969a89c3e84a121c9b3af2e4ef277cd822b988a' (2023-05-19)
  → 'github:nixos/nixpkgs/af21c31b2a1ec5d361ed8050edd0303c31306397' (2023-06-06)
```
The error I encountered from running `darwin-rebuild switch` nix-darwin command:
```
building the system configuration...
error: builder for '/nix/store/86sf71kz79yyvrgmgv20awb6jl6iyjx1-perl5.36.0-po4a-0.62.drv' failed with exit code 255;
       last 10 log lines:
       > t/cfg-single.t      (Wstat: 2048 (exited 8) Tests: 52 Failed: 8)
       >   Failed tests:  1-8
       >   Non-zero exit status: 8
       > t/cfg-split.t       (Wstat: 2048 (exited 8) Tests: 40 Failed: 8)
       >   Failed tests:  1-8
       >   TODO passed:   12, 32
       >   Non-zero exit status: 8
       > Files=29, Tests=309, 364 wallclock secs ( 0.98 usr  0.37 sys + 151.76 cusr 161.90 csys = 315.01 CPU)
       > Result: FAIL
       > Failed 3/29 test programs. 24/309 subtests failed.
       For full logs, run 'nix log /nix/store/86sf71kz79yyvrgmgv20awb6jl6iyjx1-perl5.36.0-po4a-0.62.drv'.
error: 1 dependencies of derivation '/nix/store/chvlb1whxiffk7wnhi2bn3dp4arxfji4-util-linux-2.39.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yj16j20ifjivx3ncv0l1panwkv9z4q5b-bat-extras-batman-2023.03.21.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l85sc3sg2i57cqkyyb5wxy2x2y0hs9cq-hm_.localbinpreview.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3vc9qaaxm8n9nhh4lcfgz93g1xmmv0iz-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hjy38y86kbciirkiflrnd5lcxl28nyhf-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hzgbmin70s3vhplafpw5kf8ingzbxjs2-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/skd5qz4270hvzclrvdnmk79ck2ac6mgp-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r3rvwhccj65lpf0aakb6638gh0bj0isx-activation-erik.krieg.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9bziwfjcvc0pls6n91n1pnzwg7l18wm9-darwin-system-23.11.20230606.af21c31+darwin4.4338bc8.drv' failed to build
```
### Notify maintainers

@eliasnaur @wegank @K900

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.5.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(erik.krieg): `"unstable"`
 - channels(root): `"nixpkgs, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236560
