From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: populate load-path recursively
Date: Fri, 26 Aug 2022 13:56:32 +0000
Message-ID: <161445.rc956070637@nixpkgs.nixlore.dev>
In-Reply-To: <161445.rc954434189@nixpkgs.nixlore.dev>
References: <161445@nixpkgs.nixlore.dev> <161445.rc954434189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161445#discussion_r956070637
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/site-start.el b/pkgs/applications/editors/emacs/site-start.el
> @@ -5,22 +5,14 @@ The list is ordered from more-specific (the user profile) to the
> [...]
> +;;; Extend `load-path' to search for elisp files in subdirectories of all folders in `NIX_PROFILES'.
> +;;; Non-Nix distros have similar logic in /usr/share/emacs/site-lisp/subdirs.el.
> +;;; See https://www.gnu.org/software/emacs/manual/html_node/elisp/Library-Search.html
> +(dolist (profile (nix--profile-paths))
> +  (let ((default-directory (expand-file-name "share/emacs/site-lisp/" profile)))
> +    (when (file-exists-p default-directory)
> +      (setq load-path (cons default-directory load-path))
> +      (normal-top-level-add-subdirs-to-load-path))))

@AndersonTorres Quick reminder - see my follow up on the other review thread. Thanks again!
