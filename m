From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perceptualdiff: fix darwin support
Date: Wed, 05 May 2021 00:42:00 +0000
Message-ID: <121646.rc626194660@nixpkgs.nixlore.dev>
In-Reply-To: <121646.rc625864912@nixpkgs.nixlore.dev>
References: <121646@nixpkgs.nixlore.dev> <121646.rc625864912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121646#discussion_r626194660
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

Sorry I got confused, it's the jxr that does that, the exr dylib name is set to just the name of the file, not the full path, so we need to change it to the full path in the nix store.
