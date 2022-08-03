From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foremost: unbreak on Darwin
Date: Wed, 03 Aug 2022 21:29:57 +0000
Message-ID: <184825.rc937154582@nixpkgs.nixlore.dev>
In-Reply-To: <184825.patch.a04107a0af75@nixpkgs.nixlore.dev>
References: <184825@nixpkgs.nixlore.dev> <184825.patch.a04107a0af75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184825#discussion_r937154582
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/foremost/default.nix b/pkgs/tools/system/foremost/default.nix
> @@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
>    #   ld: api.o:(.bss+0xbdba0): multiple definition of `wildcard'; main.o:(.bss+0xbd760): first defined here
>    NIX_CFLAGS_COMPILE = "-fcommon";
>  
> -  makeFlags = [ "PREFIX=$(out)" ];
> +  makeFlags = [ "PREFIX=$(out)" ] ++ lib.optional stdenv.isDarwin [ "mac" ];

s/lib.optional/lib.optionals/
