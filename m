From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dumb-init: fix dynamic compilation
Date: Wed, 11 Jan 2023 01:21:02 +0000
Message-ID: <210030.rc1066490667@nixpkgs.nixlore.dev>
In-Reply-To: <210030.rc1066452967@nixpkgs.nixlore.dev>
References: <210030@nixpkgs.nixlore.dev> <210030.rc1066452967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210030#discussion_r1066490667
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/dumb-init/default.nix b/pkgs/applications/virtualization/dumb-init/default.nix
> @@ -11,7 +11,11 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  buildInputs = lib.optionals (!stdenv.hostPlatform.isMusl) [ glibc.static ];
> +  postPatch = lib.optionalString (!stdenv.hostPlatform.isStatic) ''
> +    substituteInPlace Makefile --replace "-static" ""
> +  '';
> +
> +  buildInputs = lib.optionals (!stdenv.hostPlatform.isMusl) (if stdenv.hostPlatform.isStatic then [ glibc.static ] else [ glibc ]);

Done.
