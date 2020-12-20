From: "r3v2d0g" <r3v2d0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs: replace 'emacs.nativeComp' in wrapper with 'nativeComp'
Date: Sun, 20 Dec 2020 20:23:39 +0000
Message-ID: <107284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107284
X-GitHub-Login: r3v2d0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I was having the following evaluation error since #104010 was merged:
```
error: --- EvalError ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
at: (106:26) in file: /nix/store/5aigpip3sx9lg5sfzjhsx2xciy143f2p-source/pkgs/build-support/emacs/wrapper.nix

   105|         mkdir -p $out/share/emacs/site-lisp
   106|         ${optionalString emacs.nativeComp ''
      |                          ^
   107|           mkdir -p $out/share/emacs/native-lisp

attribute 'nativeComp' missing
```
This was due to the use of `emacs.nativeComp` in one place while `nativeComp` (set to `emacs.nativeComp or false`) should have been used, and was actually used everywhere else in the file.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107284
base-commit: a333985d59dd190f7b3dd96c862962fc8a09c5fd
