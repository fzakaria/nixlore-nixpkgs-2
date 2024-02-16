From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: fix load-path and native-comp-eln-load-path
Date: Fri, 16 Feb 2024 15:40:53 +0000
Message-ID: <251529.c1948658546@nixpkgs.nixlore.dev>
In-Reply-To: <251529@nixpkgs.nixlore.dev>
References: <251529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251529#issuecomment-1948658546
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Note that https://github.com/NixOS/nixpkgs/pull/251529#issuecomment-1946782992 already explains what I'm about to explain, but I'm restating it for future reference.)

The reason this affects Doom specifically is because of the following. For reasons I don't fully understand, Doom calls emacs with `-q --no-site-file` and then manually loads the site files. A comment on `bin/doom` explains it:

```
;; - I intentionally avoid loading site files, so lisp/doom-cli.el can load them
;;   by hand later. There, I can suppress and deal with unhelpful warnings (e.g.
;;   "package cl is deprecated"), "Loading X...DONE" spam, and any other
;;   disasterous side-effects.
;;
;;   But be careful not to use -Q! It implies --no-site-lisp, which omits the
;;   site-lisp directory from `load-path'.
```

`doom-cli.el` then tries to load the site file itself:

```lisp
  (let ((inhibit-message (not init-file-debug)))
    (require 'cl nil t)
    (unless site-run-file
      (let ((site-run-file "site-start")
            (tail load-path)
            (lispdir (expand-file-name "../lisp" data-directory))
            dir)
        (while tail
          (setq dir (car tail))
          (let ((default-directory dir))
            (load (expand-file-name "subdirs.el") t inhibit-message t))
          (unless (string-prefix-p lispdir dir)
            (let ((default-directory dir))
              (load (expand-file-name "leim-list.el") t inhibit-message t)))
          (setq tail (cdr tail)))
        (load site-run-file t inhibit-message))))
```

That is, Doom expects `(load "site-start")` to find site-start.el, but I'm not sure that is guaranteed to work: `load` searches `load-path` (populated via `EMACSLOADPATH` -> `subdirs.el`), while presumably "normal" site-start.el loading is hard-coded to look at `$out/share/emacs/site-lisp/site-start.el`. 

Nevertheless, one may expect it to work if the `load-path` is not too weird, and indeed it works if `EMACSLOADPATH` originally points to `/nix/store/HASH-emacs-packages-deps/share/emacs/site-lisp:`, because this directory contains a `site-start.el` file. But if you use `emacsWithPackages` twice, `EMACSLOADPATH` equals  `/nix/store/HASH-emacs-with-packages-VERSION/share/emacs/site-lisp:` as in the error message. This previously worked due to the `emacs` symlink, but double-applying `emacsWithPackages` is not a supported use case.
