From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide/php-packages: Drop pkgs from arguments to packages
Date: Sat, 27 Feb 2021 11:14:43 +0000
Message-ID: <114551.rc584108146@nixpkgs.nixlore.dev>
In-Reply-To: <114551.patch.5ad7fb28f6a8@nixpkgs.nixlore.dev>
References: <114551@nixpkgs.nixlore.dev> <114551.patch.5ad7fb28f6a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114551#discussion_r584108146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/mongodb/default.nix b/pkgs/development/php-packages/mongodb/default.nix
> @@ -1,20 +1,21 @@
> [...]
>      cyrus_sasl
>      icu64
>      openssl
>      snappy
>      zlib
>      pcre'
> -  ] ++ lib.optional (pkgs.stdenv.isDarwin) pkgs.darwin.apple_sdk.frameworks.Security;
> +  ] ++ lib.optionals (stdenv.isDarwin) darwin.apple_sdk.frameworks.Security;

```suggestion
  ] ++ lib.optionals stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
```
Also darwin should probably be dropped and replaced with Security. Something for another PR though.
