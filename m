From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: populate load-path recursively
Date: Thu, 25 Aug 2022 01:59:18 +0000
Message-ID: <161445.rc954433825@nixpkgs.nixlore.dev>
In-Reply-To: <161445.patch.a131be8f9986@nixpkgs.nixlore.dev>
References: <161445@nixpkgs.nixlore.dev> <161445.patch.a131be8f9986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161445#discussion_r954433825
X-GitHub-Login: AndersonTorres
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

Cam you point me a concrete example? Gentoo, Arch etc.?
