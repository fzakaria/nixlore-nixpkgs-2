From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yed: mark as broken if jre.gtk3 is not available
Date: Mon, 23 Nov 2020 18:26:02 +0000
Message-ID: <104698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104698
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cleans up nixpkgs-review report on darwin

###### Motivation for this change

Should remove a following message seen in nixpkgs-review on macOS:
```
error: while querying the derivation named 'yEd-3.20.1':
while evaluating the attribute 'buildInputs' of the derivation 'yEd-3.20.1' at ~/.cache/nixpkgs-review/rev-31487784f9ae66e715b2df1e7727119890d05a39-dirty/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating 'getOutput' at ~/.cache/nixpkgs-review/rev-31487784f9ae66e715b2df1e7727119890d05a39-dirty/nixpkgs/lib/attrsets.nix:464:23, called from undefined position:
while evaluating anonymous function at ~/.cache/nixpkgs-review/rev-31487784f9ae66e715b2df1e7727119890d05a39-dirty/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:143:17, called from undefined position:
attribute 'gtk3' missing, at ~/.cache/nixpkgs-review/rev-31487784f9ae66e715b2df1e7727119890d05a39-dirty/nixpkgs/pkgs/applications/graphics/yed/default.nix:14:19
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104698
base-commit: 552eb717c13d933f84c5a742b1316d498f040f7c
