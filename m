From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_chromium:_Unblock_nixos-unstable_by_using_the_corre?= =?utf-8?q?ct_argument_to_fet=E2=80=A6?=
Date: Sun, 06 Sep 2020 13:22:20 +0000
Message-ID: <97287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97287
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

nixos-unstable is currently blocked. See https://hydra.nixos.org/build/126501646 for an example of a failing build.

To reproduce the failure, run:
```nix-build pkgs/top-level/release.nix -A unstable --show-trace```
The failing call to `nix-instantiate` can be seen [here](https://github.com/NixOS/nixpkgs/blob/91ad566e18b28cc52bf7ed1ea13390929b2ec103/pkgs/top-level/make-tarball.nix#L93).

This fails, because `find-tarballs.nix` expects the `url` argument to `fetchurl` to be a string, while the `urls` should be used when multiple sources are needed.

This commit fixes a single instance of this problem, and this fix seems to be enough to unblock nixos-unstable. I am also preparing a follow-up PR to fix all additional instances of the problem.

CC: @jonringer

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97287
base-commit: 9380c61a19be18c31122756abf3e5de60f93a897
