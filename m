From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix overriding with attrset when finalAttrs isn't used
Date: Mon, 03 Jul 2023 18:54:29 +0000
Message-ID: <241328.rc1251197865@nixpkgs.nixlore.dev>
In-Reply-To: <241328.patch.42c94d06fdb6@nixpkgs.nixlore.dev>
References: <241328@nixpkgs.nixlore.dev> <241328.patch.42c94d06fdb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241328#discussion_r1251197865
X-GitHub-Login: figsoda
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

does this work the same?

```suggestion
          makeDerivationExtensible (self: attrs // (if lib.isFunction f0 then f self attrs else f0)))
```
