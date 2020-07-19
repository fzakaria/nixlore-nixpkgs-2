From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] apparmor: fix and improve the service
Date: Sun, 19 Jul 2020 03:58:19 +0000
Message-ID: <93457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an attempt to improve the integration of `AppArmor` into `NixOS`.
It's still a code which needs testing, but it is ready for review.

###### Motivation for this change
The current `security.apparmor` service has several problems :
- `ExecStop` is missing the included paths used in `ExecStart` therefore most profiles using `#include` are not removed and when a profile changes this leaves the old version loaded into the kernel, causing potential troubles.
- `/etc/apparmor.d` is not populated as expected by `aa-*` tools.
- Profiles distributed by AppArmor's upstream (eg. `<abstractions/base>`) use the FHS (Filesystem Hierarchy Standard) but the FHS does not match paths in the Nix store.
- Any enabling, disabling or change to an AppArmor's profile causes `security.apparmor` to be restarted and thus also all other services which have `Requires=apparmor.service`.
- All profile are loaded in `enforce` mode, there is no way to select between `enforce` and `complain` confinement modes for each profile.
- Caching of compiled profiles cannot be enabled.

###### Things done
- [X] Fix reloading of `apparmor.service`, and enable `reloadIfChanged` (see comment next to this setting for the why and how).
- [X] Use `alias` when it makes sense to use the FHS in order to reuse AppArmor's upstream profiles.
- [X] Remove option `profiles` in favor of option `policies` allowing to disable individual profiles, or disable their enforcing (aka. `complain` mode).
- [X] Add option `includes` to be able to fix or modify included profiles (like `<abstractions/base>`).
- [X] Fix profile of `ping`.
- [X] Add option `enableCache` to enable caching of compiled profiles (note that it works with `transmission`'s profile but not `ping`'s profile, I don't know why).
- [X] Add binary `aa-teardown`, and use it in `ExecStartPre` and `ExecStop`.
- [X] Add binary `aa-remove-unknown`, and use it in `ExecReload`.
- [X] Add option `killUnconfinedConfinables` to kill processes which are not confined but have a profile.
- [X] Configure `apparmor_parser` through `/etc/apparmor/parser.conf`.
- [X] Configure `aa-logprof` through `/etc/apparmor/logprof.conf`.
- [X] Adapt `virtualisation.lxc`,  `virtualisation.lxd` and `services.torrent.transmission`.
- [ ] Make `aa-enforce` and ˋaa-complainˋ work?

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93457
base-commit: e7710c9cb9893c920beeb5945234c718bcc1c457
