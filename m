From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] routino: fix on darwin
Date: Thu, 06 May 2021 22:45:26 +0000
Message-ID: <121959.rc627811818@nixpkgs.nixlore.dev>
In-Reply-To: <121959.patch.10810f5ced9a@nixpkgs.nixlore.dev>
References: <121959@nixpkgs.nixlore.dev> <121959.patch.10810f5ced9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121959#discussion_r627811818
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/routino/default.nix b/pkgs/tools/misc/routino/default.nix
> @@ -21,6 +21,11 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  postPatch = lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace Makefile.conf \
> +      --replace @PREFIX@ $out

```suggestion
      --subst-var-by PREFIX $out
```
