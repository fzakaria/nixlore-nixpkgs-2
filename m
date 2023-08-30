From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-macport: build on LLVM 14
Date: Wed, 30 Aug 2023 04:41:55 +0000
Message-ID: <252244.rc1309647105@nixpkgs.nixlore.dev>
In-Reply-To: <252244.rc1309602041@nixpkgs.nixlore.dev>
References: <252244@nixpkgs.nixlore.dev> <252244.rc1309602041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252244#discussion_r1309647105
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -337,6 +340,9 @@ mkDerivation (finalAttrs: (lib.optionalAttrs withNativeCompilation {
>    ++ lib.optional withXwidgets "--with-xwidgets"
>    ;
>  
> +  CFLAGS = lib.optional (variant == "macport")

> Put this inside env.
> Also, use NIX_CFLAGS_COMPILE

Gotcha! Would you prefer something in `env.NIX_CFLAGS_COMPILE` over a `CFLAGS` declaration in `configureFlags`?  I saw the latter in a few other derivations, and this configure script seems to respect it.

> P.S.: is this limited to MacPort, or it should affect mainline-for-macos too?

I haven't looked, but I think mainline does not have the same threading model. It theoretically can occur if mainline uses blocks :)
