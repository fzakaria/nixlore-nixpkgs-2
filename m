From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapcache: fix build on linux
Date: Sun, 09 Jul 2023 20:06:55 +0000
Message-ID: <242411.rc1257535207@nixpkgs.nixlore.dev>
In-Reply-To: <242411.rc1257500207@nixpkgs.nixlore.dev>
References: <242411@nixpkgs.nixlore.dev> <242411.rc1257500207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242411#discussion_r1257535207
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/geospatial/mapcache/default.nix b/pkgs/servers/geospatial/mapcache/default.nix
> @@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
>      "-DAPACHE_MODULE_DIR=${placeholder "out"}/modules"
>    ];
>  
> -  env.NIX_CFLAGS_COMPILE = "-std=c99";
> +  env.NIX_CFLAGS_COMPILE = if stdenv.isDarwin then "-std=c99" else "";

done
