From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tup: 0.7.10 -> 0.7.11
Date: Sat, 15 May 2021 20:26:36 +0000
Message-ID: <123157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123157
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New features:
 - ^t flag can be used to mark commands with "transient" outputs. These
outputs are
removed after all dependent commands have been processed. (See the manual
for details if you think this will be useful for you)
 - Internal lua version is now 5.4.3

Bug fixes:
 - Environment variable changes now show in --debug-logging logs
 - Including a lua file from a regular Tupfile no longer breaks updating
variables w
ith +=
 - tup32detect.exe no longer gets flagged as a virus (
https://github.com/gittup/tup/issues/411)
 - Tup now detects if it is running inside of Conemu's dependency injection
and issues a warning
 - Changing external files now correctly re-parses if full_deps=1 (thanks
alightr!)
 - 'tup varsed' now works inside a 'tup generate' script
 - Fixes to the progress bar that sometimes showed a non-zero ending state.
 - Argument ordering for partial updates is no longer strict (both 'tup
filename -k' and 'tup -k filename' should work to update filename with the
keep-going flag enabled).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123157
base-commit: 5548ff174ca661d6585f8838a9d1c72003daf603
