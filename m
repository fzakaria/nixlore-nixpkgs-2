From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go: default to 1.16, use binary bootstrap for all platforms
Date: Tue, 16 Feb 2021 00:54:49 +0000
Message-ID: <113230.rc576488186@nixpkgs.nixlore.dev>
In-Reply-To: <113230.rc576483328@nixpkgs.nixlore.dev>
References: <113230@nixpkgs.nixlore.dev> <113230.rc576483328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113230#discussion_r576488186
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.15.nix b/pkgs/development/compilers/go/1.15.nix
> @@ -11,9 +11,9 @@ let
> [...]
>    inherit (lib) optionals optionalString;
>  
> -  go_bootstrap = callPackage ./bootstrap.nix {
> -    inherit Security;
> -  };
> +  version = "1.15.8";
> +
> +  go_bootstrap = callPackage ./bootstrap.nix { };

Over on the installing from source [instructions](https://golang.org/doc/install/source#bootstrapFromBinaryRelease) they say that we can use any version as bootstrap so I think that we can use any version of Go and we don't have to use one per version. IIRC the bootstrap is used to build the compiler then the compiler is then used to build itself anyway.
