From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpc: support darwin
Date: Mon, 29 Aug 2022 23:08:07 +0000
Message-ID: <188866.rc957863601@nixpkgs.nixlore.dev>
In-Reply-To: <188866.patch.0aaca0a6204d@nixpkgs.nixlore.dev>
References: <188866@nixpkgs.nixlore.dev> <188866.patch.0aaca0a6204d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188866#discussion_r957863601
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fpc/default.nix b/pkgs/development/compilers/fpc/default.nix
> @@ -11,7 +11,12 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  buildInputs = [ startFPC gawk ];
> +  buildInputs = [ startFPC gawk ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      libiconv
> +    ]
> +    ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ CoreFoundation ]);

```suggestion
    ++ lib.optionals stdenv.isDarwin [
      libiconv
      darwin.apple_sdk.frameworks.CoreFoundation
    ];
```
