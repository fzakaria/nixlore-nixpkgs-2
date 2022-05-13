From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsWrapper: Put autoloads behind optional flag
Date: Fri, 13 May 2022 00:27:57 +0000
Message-ID: <171393.rc871910017@nixpkgs.nixlore.dev>
In-Reply-To: <171393.patch.c9a4439a993d@nixpkgs.nixlore.dev>
References: <171393@nixpkgs.nixlore.dev> <171393.patch.c9a4439a993d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171393#discussion_r871910017
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
> @@ -228,7 +232,8 @@ runCommand
>          --subst-var-by bash ${emacs.stdenv.shell} \
>          --subst-var-by wrapperSiteLisp "$deps/share/emacs/site-lisp" \
>          --subst-var-by wrapperSiteLispNative "$deps/share/emacs/native-lisp:" \
> -        --subst-var-by autoloadExpression "-l cl-loaddefs -l nix-generated-autoload" \
> +        --subst-var-by autoloadExpression \
> +          "${if withAutoloads then "'-l cl-loaddefs -l nix-generated-autoload'" else "''"}" \

`lib.optionalString` would be more interesting
