From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.catalogue: fix expression
Date: Thu, 03 Sep 2020 21:52:48 +0000
Message-ID: <97050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97050
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
fix a minor boo boo from 377242d5875b871faed3a942161185594b8f32fa

can't do `nixpkgs-review` while staging is like this :(
```
error: while evaluating anonymous function at /home/jon/.cache/nixpkgs-review/pr-97008-2/nixpkgs/lib/meta.nix:46:54, called from undefined position:
while evaluating 'isDerivation' at /home/jon/.cache/nixpkgs-review/pr-97008-2/nixpkgs/lib/attrsets.nix:305:18, called from /home/jon/.cache/nixpkgs-review/pr-97008-2/nixpkgs/lib/meta.nix:46:62:
while evaluating 'callPackageWith' at /home/jon/.cache/nixpkgs-review/pr-97008-2/nixpkgs/lib/customisation.nix:117:35, called from /home/jon/.cache/nixpkgs-review/pr-97008-2/nixpkgs/pkgs/top-level/python-packages.nix:1037:15:
while evaluating 'makeOverridable' at /home/jon/.cache/nixpkgs-review/pr-97008-2/nixpkgs/lib/customisation.nix:67:24, called from /home/jon/.cache/nixpkgs-review/pr-97008-2/nixpkgs/lib/customisation.nix:121:8:
duplicate formal function argument 'pytestCheckHook' at /home/jon/.cache/nixpkgs-review/pr-97008-2/nixpkgs/pkgs/development/python-modules/catalogue/default.nix:5:3
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97050
base-commit: 377242d5875b871faed3a942161185594b8f32fa
