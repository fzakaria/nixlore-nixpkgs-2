From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: populate load-path recursively
Date: Thu, 25 Aug 2022 02:11:08 +0000
Message-ID: <161445.rc954438079@nixpkgs.nixlore.dev>
In-Reply-To: <161445.rc954433825@nixpkgs.nixlore.dev>
References: <161445@nixpkgs.nixlore.dev> <161445.rc954433825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161445#discussion_r954438079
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

Thanks so much for the review!

Here's the full contents of `usr/share/emacs/28.1/site-lisp/subdirs.el` from Arch's package:
```elisp
(if (fboundp 'normal-top-level-add-subdirs-to-load-path)
    (normal-top-level-add-subdirs-to-load-path))
```

If you want to verify, you can download the package archive from https://archlinux.org/packages/extra/x86_64/emacs/

---

Also, here's an excerpt from [the relevant Emac's info page](https://www.gnu.org/software/emacs/manual/html_node/elisp/Library-Search.html)
> For each directory in load-path, Emacs then checks to see if it contains a file subdirs.el, and if so, loads it. The subdirs.el file is created when Emacs is built/installed, and contains code that causes Emacs to add any subdirectories of those directories to load-path. Both immediate subdirectories and subdirectories multiple levels down are added. But it excludes subdirectories whose names do not start with a letter or digit, and subdirectories named RCS or CVS, and subdirectories containing a file named .nosearch.
