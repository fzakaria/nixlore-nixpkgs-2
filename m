From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnushogi build failed silently, leaving an empty output directory
Date: Wed, 18 Jan 2023 18:42:44 +0000
Message-ID: <211433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211433
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Position: https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/gnushogi/default.nix

Reproducible on the master branch as well as on nixos-22.11.

Steps to reproduce the behavior:
1.   build `gnushogi`
2.   `ls result/`

### Build log

| branch | date | commit | file | status |
|-|-|-|-|-|
| nixos-unstable | 2023-01-15 | 6dccdc458512abce8d19f74195bb20fdb067df50 | [ivy7byryh7als947x91cmqflawccjf5n-gnushogi-1.4.2.drv.log](https://gist.github.com/ShamrockLee/5af82885c5d00e99a6df9e089e552c71#file-ivy7byryh7als947x91cmqflawccjf5n-gnushogi-1-4-2-drv-log) | silent failure |
| nixos-22.11 | 2023-01-16 | 2f9fd351ec37f5d479556cd48be4ca340da59b8f | [avyysmzc3zxfi86x2k2a5v6dr93ysa39-gnushogi-1.4.2.drv.log](https://gist.github.com/ShamrockLee/5af82885c5d00e99a6df9e089e552c71#file-avyysmzc3zxfi86x2k2a5v6dr93ysa39-gnushogi-1-4-2-drv-log) | silent failure |
| nixos-21.11 | 2020-08-02 | eabc38219184cc3e04a974fe31857d8e0eac098d | [5akqnaxjr979zljs99h35zpg714fkc4v-gnushogi-1.4.2.drv.log](https://gist.github.com/ShamrockLee/5af82885c5d00e99a6df9e089e552c71#file-5akqnaxjr979zljs99h35zpg714fkc4v-gnushogi-1-4-2-drv-log) | success |

https://gist.github.com/ShamrockLee/5af82885c5d00e99a6df9e089e552c71

### Additional context
Add any other context about the problem here.

### Notify maintainers

@ciil

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 22.11 (Raccoon), 22.11.20230110.54644f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/store/qwgw2b19ga8dr7c6wfpd6p87bdjyrnha-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211433
