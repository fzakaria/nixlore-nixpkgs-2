From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacsPackages.libgit does not work
Date: Mon, 07 Sep 2020 00:52:55 +0000
Message-ID: <97317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97317
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The Emacs package `libgit` is not properly installed at byte-compilation time, nor can it be easily installed during a live Emacs session.

**To Reproduce**
Using Nix, install the Melpa package `libgit` alongside Emacs. Try to `(require 'libgit)` during an Emacs session.

**Expected behavior**
Either a prebuilt `libgit` wrapper should get loaded, or we should be able to build it during an Emacs session.

**Additional context**
We presently can't build it live since the Nix store is read-only. Here's the backtrace:

``` elisp
Debugger entered--Lisp error: (file-error "Creating directory" "Read-only file system" "/nix/store/snpix0z801kdld67rcvvfvmcbxxgc7np-emacs-...")
  (signal file-error ("Creating directory" "Read-only file system" "/nix/store/snpix0z801kdld67rcvvfvmcbxxgc7np-emacs-..."))
  (files--ensure-directory "/nix/store/snpix0z801kdld67rcvvfvmcbxxgc7np-emacs-...")
  (make-directory "/nix/store/snpix0z801kdld67rcvvfvmcbxxgc7np-emacs-..." parents)
  (libgit--configure)
  (libgit-load)
  (byte-code "\300 \210\301\302!\207" [libgit-load provide libgit] 2)
  (require libgit)
  (eval (require 'libgit) t)
  (eval-expression (require 'libgit) nil nil 127)
  (funcall-interactively eval-expression (require 'libgit) nil nil 127)
  (call-interactively eval-expression nil nil)
  (command-execute eval-expression)
```

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.16-gnu, NixOS, 20.09pre239318.c59ea8b8a0e (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20200721_ff314f1`
 - channels(brian): `"nixos-20.09pre225673.8ba41a1e149"`
 - channels(root): `"nixos-20.09pre239318.c59ea8b8a0e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97317
