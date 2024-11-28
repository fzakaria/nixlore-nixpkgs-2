From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages runs emacs with invocation-directory of nested package
Date: Thu, 28 Nov 2024 19:11:45 +0000
Message-ID: <145302.c2506666795@nixpkgs.nixlore.dev>
In-Reply-To: <145302@nixpkgs.nixlore.dev>
References: <145302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145302#issuecomment-2506666795
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other thing appears to be affected by this -  native compilation, which also uses `invocation-name` and `invocation-directory` - https://github.com/emacs-mirror/emacs/blob/8903106bb783c2825233c149b6799960aacdea57/lisp/emacs-lisp/comp-run.el#L302
And when emacs e.g. tries to **automatically** native-compile user's `init.el`, it can cause **really funny side-effects during compilation**, like `(use-package :ensure t)` installing package to user's `.emacs.d` directory (despite them already being installed  `emacsWithPackages`)

The change introduced in https://github.com/NixOS/nixpkgs/pull/106486 (commit https://github.com/NixOS/nixpkgs/pull/106486/commits/23d4bfb6661ca57a9e331a2cf4184232d38ac38b) says that load-path sanitization is only for convenience when hacking on emacs itself or it's nixpkgs packaging.

Now that it's affecting 2 core features of emacs itself - `emacs-restart` and native compilation, maybe the convenience of emacs hacker/packager should be given a lower priority, with load-path sanitization removed or hidden behind an option. CC @alyssais

The last test case of the following shell script shows that without sanitization (as it's inhibited by `-Q`) nested emacs processes would be working in the way emacs itself expects them to work.
```shell
#!/usr/bin/env bash
nix build --impure --expr '
{ pkgs ? import <nixpkgs> {} }:
let
  myEmacs = pkgs.emacs-nox;
  emacsWithPackages = (pkgs.emacsPackagesFor myEmacs).emacsWithPackages;
in
  emacsWithPackages (epkgs:
    (with epkgs.elpaPackages; [ undo-tree ]))
'

E=./result/bin/emacs

cat <<'EOF' > test.el
(message "load-path has %s items" (length load-path))
(message "UNDO_TREE is installed?: %s" (package-installed-p (quote undo-tree)))
EOF

cat <<'EOF' > nested.el
(with-temp-buffer
  (call-process
   (expand-file-name invocation-name invocation-directory)
   nil
   (current-buffer)
   nil
   "-Q" ;; doesn't matter whether it's "-Q" or "-q"
   "--batch"
   "--load"
   "test.el")
  (message "NESTED:\n%s" (buffer-string)))
EOF

echo "======== Running directly: -q"
$E -q --batch --load test.el

echo -e "\n======== Running directly: -Q"
$E -Q --batch --load test.el

echo -e "\n======== Running as native compilation does it"
$E -q --batch --load nested.el

echo -e "\n======== Running as native compilation does it, but outer emacs with -Q - doesn't sanitize load-path"
$E -Q --batch --load nested.el

```
