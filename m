From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrift: fix for pkgsStatic
Date: Mon, 18 Jan 2021 16:33:30 +0000
Message-ID: <109769.rc559685517@nixpkgs.nixlore.dev>
In-Reply-To: <109769.patch.38d4c0b2935b@nixpkgs.nixlore.dev>
References: <109769@nixpkgs.nixlore.dev> <109769.patch.38d4c0b2935b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109769#discussion_r559685517
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/thrift/default.nix b/pkgs/development/libraries/thrift/default.nix
> @@ -25,9 +25,9 @@ stdenv.mkDerivation rec {
>    # pythonFull.buildEnv.override { extraLibs = [ thrift ]; }
>    pythonPath = [];
>  
> -  nativeBuildInputs = [ cmake pkgconfig ];
> -  buildInputs = [ boost zlib libevent openssl python bison flex ]
> -    ++ stdenv.lib.optional (!static) twisted;
> +  nativeBuildInputs = [ cmake pkgconfig bison flex ];

pkg-config
