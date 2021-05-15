From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [staging-next] llvmPackages_{7-12} stdenvs: link all resource files from compiler-rt
Date: Sat, 15 May 2021 15:12:06 +0000
Message-ID: <123121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123121
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely due to an oversight, after 7869d1654517c028aa76fc1dedc9b5ac301a867a
some of the resource files of compiler-rt are installed to $dev/include
instead of $out/share which breaks the assumption of multiple cc
wrappers in llvmPackages. To resolve this without causing a mass rebuild
on darwin, link the files from the wrong location into the correct place
in clang's resource root.

The proper fix for this is #123103 which however causes a darwin stdenv
rebuild and should go through staging first.

---

Not sure if this will work, waiting for the rebuild count from ofborg.

###### Motivation for this change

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123121
base-commit: ec10b0958d019088a84470b4ebf3a8ce393b244f
