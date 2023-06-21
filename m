From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: let overrideAttrs accept attrset OR function
Date: Wed, 21 Jun 2023 14:39:53 +0000
Message-ID: <239005.rc1237123036@nixpkgs.nixlore.dev>
In-Reply-To: <239005.patch.0fdae3153156@nixpkgs.nixlore.dev>
References: <239005@nixpkgs.nixlore.dev> <239005.patch.0fdae3153156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239005#discussion_r1237123036
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -41,7 +41,7 @@ let
>                else x;
>          in
>            makeDerivationExtensible
> -            (self: let super = rattrs self; in super // f self super);
> +            (self: let super = rattrs self; in super // (if builtins.isFunction f0 then f self super else f0));

```suggestion
            (self: let super = rattrs self; in super // (if builtins.isFunction || f0?__functor f0 then f self super else f0));
```

required?
