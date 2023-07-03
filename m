From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix overriding with attrset when finalAttrs isn't used
Date: Mon, 03 Jul 2023 20:12:41 +0000
Message-ID: <241328.rc1251251478@nixpkgs.nixlore.dev>
In-Reply-To: <241328.rc1251197865@nixpkgs.nixlore.dev>
References: <241328@nixpkgs.nixlore.dev> <241328.rc1251197865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241328#discussion_r1251251478
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -62,7 +62,7 @@ let
>                  f0 self super
>                else x;
>          in
> -          makeDerivationExtensible (self: attrs // f self attrs))
> +          makeDerivationExtensible (self: attrs // (if builtins.isFunction f0 || f0?__functor then f self attrs else f0)))

lib is avoided in these 2 functions for performance reasons (i recall @roberth saying something like that in the original overlay like override PR)
