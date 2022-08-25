From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: populate load-path recursively
Date: Thu, 25 Aug 2022 02:19:26 +0000
Message-ID: <161445.rc954441106@nixpkgs.nixlore.dev>
In-Reply-To: <161445.rc954433825@nixpkgs.nixlore.dev>
References: <161445@nixpkgs.nixlore.dev> <161445.rc954433825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161445#discussion_r954441106
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/site-start.el b/pkgs/applications/editors/emacs/site-start.el
> @@ -5,22 +5,14 @@ The list is ordered from more-specific (the user profile) to the
> [...]
> -       (paths (apply #'append
> -                     (mapcar (lambda (profile-dir)
> -                               (let ((site-lisp (concat profile-dir "/share/emacs/site-lisp/")))
> -                                 (cons site-lisp (funcall subdirectory-sites site-lisp))))
> -                             (nix--profile-paths)))))
> -  (setq load-path (append paths load-path)))
> +;;; Extend `load-path' to search for elisp files in subdirectories of all folders in `NIX_PROFILES'.
> +;;; Non-Nix distros have similar logic in /usr/share/emacs/site-lisp/subdirs.el.

P.S. I left out the `(fboundp 'normal-top-level-add-subdirs-to-load-path)` predicate because we know its present for Emacs built by Nixpkgs. Amusingly I just checked git blame on the Emacs source repo... that function was introduced all the way back in 1998.

And here's where the upstream Emacs makefile generates `subdirs.el` (lines 525-533): https://git.savannah.gnu.org/cgit/emacs.git/tree/Makefile.in?h=master#n525
