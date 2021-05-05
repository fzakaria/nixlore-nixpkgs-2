From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perceptualdiff: fix darwin support
Date: Wed, 05 May 2021 04:33:27 +0000
Message-ID: <121646.rc626246666@nixpkgs.nixlore.dev>
In-Reply-To: <121646.rc625864912@nixpkgs.nixlore.dev>
References: <121646@nixpkgs.nixlore.dev> <121646.rc625864912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121646#discussion_r626246666
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openexr/default.nix b/pkgs/development/libraries/openexr/default.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> -  nativeBuildInputs = [ cmake ];
> +  nativeBuildInputs = [ cmake ] ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;

You are right, I tested it again and it's not necessary, not sure why I added this sorry. Reverted.
