From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] go-bindata: use maintained copy
Date: Sat, 06 Feb 2021 16:23:07 +0000
Message-ID: <112164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112164
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


**This might need to merge into staging instead?**

###### Motivation for this change

Existing go-bindata is old and unmaintained https://github.com/jteeuwen/go-bindata/issues/5

I've gone with https://github.com/kevinburke/go-bindata since that's the version used by HashiCorp for waypoint, Influx for InfluxDB2, and it's the copy in the homebrew repos.
It also has more recent changes and a more recent release than https://github.com/go-bindata/go-bindata

This more up-to-date copy also correctly resolves the issues we were having packaging waypoint
https://github.com/NixOS/nixpkgs/pull/100994#issuecomment-711429095
https://github.com/hashicorp/waypoint/pull/801

The bin works when running `--version`. It's also using identical details of the copy that was being used in influxdb2 for ages
```
./result/bin/go-bindata --version
go-bindata 3.22.0 (Go runtime go1.15.7).
Copyright (c) 2010-2015, Jim Teeuwen.
Copyright (c) 2017-2020, Kevin Burke.
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS (x86_64
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
Use maintained version at https://github.com/kevinburke/go-bindata

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112164
base-commit: 6969ad40209dbe2f428a8d2d61892b7b445077ec
