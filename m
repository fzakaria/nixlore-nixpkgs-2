From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs wrapper loads autoloads redundantly
Date: Wed, 12 Mar 2025 19:11:47 +0000
Message-ID: <181175.c2718861761@nixpkgs.nixlore.dev>
In-Reply-To: <181175@nixpkgs.nixlore.dev>
References: <181175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181175#issuecomment-2718861761
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou No. Having `(package-activate)` or `(package-activate-all)` also causes this warning for me:

```
⛔ Warning (package): Package org is activated too late.
The following files have already been loaded: ("/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/org" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/org-version" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/org-table" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/org-src" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/org-pcomplete" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/org-macs" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/org-macro" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/org-loaddefs" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/org-list" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/org-keys" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/org-footnote" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/org-fold" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/org-fold-core" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/org-faces" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/org-entities" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/org-cycle" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/org-compat" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/ol" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/oc" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/ob" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/ob-tangle" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/ob-table" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/ob-ref" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/ob-lob" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/ob-exp" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/ob-eval" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/ob-emacs-lisp" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/ob-core" "/nix/store/klfrbkb522ydq8ksna9ryj6lvhmsr6hj-emacs-packages-deps/share/emacs/site-lisp/elpa/org-9.7.24/ob-comint")
```

If I don't have it though, then there are many other autoloads related errors.

I have to load `org` in my literate configuration both in `init.el` and again in my `config.org` to configure things with `(use-package :config ...)`.
