From: "larsr" <larsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coqPackages.QuickChick missing dependency on perl and ocaml
Date: Fri, 26 Nov 2021 08:14:26 +0000
Message-ID: <147471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147471
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Coq tool QuickChick needs `perl` and `ocaml` to be installed to run properly.

It may be difficult to debug for someone using the module, because the error is not obvious in the GUI.

However, I don't know if the right way to solve this is to automatically install the missing modules.
(I mean, the module doesn't install `coq` which is certainly needed to use the module).
What is the nix way?

### Steps To Reproduce

Running the Coq tool QuickChick without `perl` fails with `sh: perl: command not found`.
```
nix-shell --pure -p 'with coqPackages; [coq QuickChick]' --command coqtop << EOF
From QuickChick Require Import QuickChick. QuickChick (fun (_:nat) => true).
EOF
```
Running without `ocaml` fails with `/bin/sh: tput: command not found + ocamldep -modules QuickChick2e5030.ml > QuickChick2e5030.ml.depends
/bin/sh: ocamldep: command not found`

This works fine:
```
nix-shell --pure -p 'with coqPackages; [coq QuickChick perl ocaml]' --command coqtop << EOF
From QuickChick Require Import QuickChick. QuickChick (fun (_:nat) => true).
EOF
```
(It actually also needs `ncurses` because it uses the `tput` command, but it runs without it too, but is displaying an error message.)

### Expected behavior

I expect the depended modules on `perl` and `ocaml` to be pulled in automatically when installing the [`QuickChick`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/coq-modules/QuickChick) module.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@jwiegley @vbgl

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.14`
 - channels(larsr): `"nixpkgs-21.11pre333180.98747f27ecf"`
 - nixpkgs: `/Users/larsr/.nix-defexpr/channels/nixpkgs````

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- QuickChick
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147471
