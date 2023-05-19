From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.prolog-mode: use trivialBuild
Date: Fri, 19 May 2023 09:58:47 +0000
Message-ID: <232710.rc1198777948@nixpkgs.nixlore.dev>
In-Reply-To: <232710.rc1198764544@nixpkgs.nixlore.dev>
References: <232710@nixpkgs.nixlore.dev> <232710.rc1198764544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232710#discussion_r1198777948
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prolog/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prolog/default.nix
> @@ -1,22 +1,18 @@
> [...]
> -    cp $src $out/share/emacs/site-lisp/prolog.el
> -  '';
> -
>    meta = {
>      homepage = "https://bruda.ca/emacs/prolog_mode_for_emacs/";
>      description = "Prolog mode for Emacs";
>      license = lib.licenses.gpl2Plus;
> +    inherit (emacs.meta) platforms;

Oh, you are right. https://github.com/NixOS/nixpkgs/blob/a991941a3abdacd75d6d70cd1e2492d28a775d6f/pkgs/build-support/emacs/generic.nix#L22 
I have copied it from somewhere else. Then I will remove it from other places as well in the future.
