From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] flutter: 1.22.5 -> 1.22.4
Date: Fri, 29 Jan 2021 18:18:50 +0000
Message-ID: <111187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111187
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

PR #109477 bumped Flutter from 1.22.0 -> 1.22.4, and afterwards from 1.22.4 -> 1.22.5. Everything seems to work well (`flutter doctor` works), but trying to run `flutter create` results in:
```
$ flutter create project_test
...
Because every version of flutter from sdk depends on sky_engine any from sdk which is forbidden, flutter from sdk is forbidden.
So, because project_test depends on flutter any from sdk, version solving failed.
pub get failed (server unavailable) -- attempting retry 1 in 1 second...
Because every version of flutter from sdk depends on sky_engine any from sdk which is forbidden, flutter from sdk is forbidden.
So, because project_test depends on flutter any from sdk, version solving failed.
pub get failed (server unavailable) -- attempting retry 2 in 2 seconds...
Because every version of flutter from sdk depends on sky_engine any from sdk which is forbidden, flutter from sdk is forbidden.
So, because project_test depends on flutter any from sdk, version solving failed.
pub get failed (server unavailable) -- attempting retry 3 in 4 seconds...
Because every version of flutter from sdk depends on sky_engine any from sdk which is forbidden, flutter from sdk is forbidden.
So, because project_test depends on flutter any from sdk, version solving failed.
pub get failed (server unavailable) -- attempting retry 4 in 8 seconds...
Because every version of flutter from sdk depends on sky_engine any from sdk which is forbidden, flutter from sdk is forbidden.
So, because project_test depends on flutter any from sdk, version solving failed.
```
I will try to investigate later on, but for now let's unbreak Flutter by unbumping it. But let's keep some of the changes after bump just to not break backwards compatibility thrice (even if the removal of `depsSha256` is a small breaking change).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111187
base-commit: 606135bfd85c9d52b25188f7c6c7875ebd677eb4
