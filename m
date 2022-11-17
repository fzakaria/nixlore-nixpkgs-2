From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnfs: allow building with pthread support
Date: Thu, 17 Nov 2022 23:13:19 +0000
Message-ID: <194443.rc1025828504@nixpkgs.nixlore.dev>
In-Reply-To: <194443.patch.dd62635d97eb@nixpkgs.nixlore.dev>
References: <194443@nixpkgs.nixlore.dev> <194443.patch.dd62635d97eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194443#discussion_r1025828504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnfs/default.nix b/pkgs/development/libraries/libnfs/default.nix
> @@ -13,6 +13,18 @@ stdenv.mkDerivation rec {
> [...]
> +    })
> +  ];
> +
> +  configureFlags = [
> +    "--enable-pthread"
> +  ];
> +
>    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=tautological-compare";

```suggestion
```
we can probably drop this now, too
