From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs tree-sitter packages don't work
Date: Fri, 01 Jan 2021 01:06:56 +0000
Message-ID: <108089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108089
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The Emacs packages for `tree-sitter` don't successfully load.

**To Reproduce**
Run a `nix-shell` from the following `shell.nix`:
``` nix
{ pkgs ? (import <nixpkgs> {
    overlays = [
      (import (builtins.fetchTarball {
        url = https://github.com/nix-community/emacs-overlay/archive/62820bf3861af46f457ba9295f9dae16d8aa7ff7.tar.gz;
      }))
    ];
  })
}:

with pkgs;
let myEmacs =
  (emacsPackagesGen emacsUnstable).emacsWithPackages (epkgs: (with epkgs; [
    tree-sitter
    tree-sitter-langs
    tsc
  ]));
in
mkShell {
  name = "emacs-shell";
  buildInputs = [
    myEmacs
  ];
}
```
After opening Emacs from inside the `nix-shell` and running `M-: (require 'tree-sitter)`, we get the following:
``` elisp
Debugger entered--Lisp error: (file-error "Opening output file" "Read-only file system" "/nix/store/klpaapnrhcw0j2dnbkvl16yl0ilqihj7-emacs-...")
  write-region(1 4036257 "tsc-dyn.so" nil nil nil)
  mm-write-region(1 4036257 "tsc-dyn.so" nil nil nil binary t)
  mm-save-part-to-file((#<buffer  *mm*-347878> ("application/octet-stream") nil nil ("attachment" (filename . "tsc-dyn.so")) nil nil nil) "tsc-dyn.so")
  url-copy-file("https://github.com/ubolonton/emacs-tree-sitter/rel..." "tsc-dyn.so" :ok-if-already-exists)
  tsc-dyn-get--download("0.12.1")
  tsc-dyn-get-ensure("0.12.1")
  (progn (defconst tsc--dyn-version "0.12.1" "Required version of the dynamic module `tsc-dyn'.") (require 'tsc-dyn-get) (tsc-dyn-get-ensure tsc--dyn-version))
  eval((progn (defconst tsc--dyn-version "0.12.1" "Required version of the dynamic module `tsc-dyn'.") (require 'tsc-dyn-get) (tsc-dyn-get-ensure tsc--dyn-version)) t)
  #f(compiled-function (&rest body) "Like `progn', but evaluates the body at compile time and at\nload time.  In interpreted code, this is entirely equivalent to\n`progn', except that the value of the expression may be (but is\nnot necessarily) computed at load time if eager macro expansion\nis enabled." #<bytecode 0x1fcfc09bbf13>)((defconst tsc--dyn-version "0.12.1" "Required version of the dynamic module `tsc-dyn'.") (require 'tsc-dyn-get) (tsc-dyn-get-ensure tsc--dyn-version))
  (eval-and-compile (defconst tsc--dyn-version "0.12.1" "Required version of the dynamic module `tsc-dyn'.") (require 'tsc-dyn-get) (tsc-dyn-get-ensure tsc--dyn-version))
  eval-buffer(#<buffer  *load*-668460> nil "/nix/store/klpaapnrhcw0j2dnbkvl16yl0ilqihj7-emacs-..." nil t)  ; Reading at buffer position 1003
  load-with-code-conversion("/nix/store/klpaapnrhcw0j2dnbkvl16yl0ilqihj7-emacs-..." "/nix/store/klpaapnrhcw0j2dnbkvl16yl0ilqihj7-emacs-..." nil t)
  require(tsc)
  eval-buffer(#<buffer  *load*> nil "/nix/store/klpaapnrhcw0j2dnbkvl16yl0ilqihj7-emacs-..." nil t)  ; Reading at buffer position 775
  load-with-code-conversion("/nix/store/klpaapnrhcw0j2dnbkvl16yl0ilqihj7-emacs-..." "/nix/store/klpaapnrhcw0j2dnbkvl16yl0ilqihj7-emacs-..." nil t)
  require(tree-sitter)
  eval((require 'tree-sitter) t)
  eval-expression((require 'tree-sitter) nil nil 127)
  funcall-interactively(eval-expression (require 'tree-sitter) nil nil 127)
  call-interactively(eval-expression nil nil)
  command-execute(eval-expression)
```
**Expected behavior**
The `tree-sitter` packages should be properly loaded, and they should offer syntax-highlighting for select languages.

**Notify maintainers**
No one has any particular responsibility for this package. But @adisbladis might be interested in this.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.3-gnu, NixOS, 21.03pre260232.733e537a8ad (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - channels(root): `"nixos-21.03pre260232.733e537a8ad"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108089
