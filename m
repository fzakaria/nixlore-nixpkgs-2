From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] treewide: add targetPrefix to hardcoded references to CC=cc
Date: Tue, 16 Feb 2021 11:08:51 +0000
Message-ID: <113295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113295
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
While working on fixing cross-compilation of some packages, I noticed that over and over I had to replace `CC=cc` with `CC=${stdenv.cc.targetPrefix}cc` so that it would use the cross-compiler. I have made this change treewide.

Should not affect `build -> build` compilation since the prefix becomes the empty string.

Replicate with
```ShellSession
$ find pkgs -type f -name '*nix' | xargs sed -i '' 's/CXX=c\+\+/CXX=\$\{stdenv\.cc\.targetPrefix\}c\+\+/g'
$ find pkgs -type f -name '*nix' | xargs sed -i '' 's/LD=cc/LD=\$\{stdenv\.cc\.targetPrefix\}cc/g'
$ find pkgs -type f -name '*nix' | xargs sed -i '' 's/CC=cc/CC=\$\{stdenv\.cc\.targetPrefix\}cc/g'
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/113295
base-commit: f583732ec0194a8976bb1fa54500a3e9bb6de888
