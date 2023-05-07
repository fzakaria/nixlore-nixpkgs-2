From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm.ui: use buildNpmPackage
Date: Sun, 07 May 2023 23:56:24 +0000
Message-ID: <230560.rc1186935716@nixpkgs.nixlore.dev>
In-Reply-To: <230560.patch.ea1cef8c0015@nixpkgs.nixlore.dev>
References: <230560@nixpkgs.nixlore.dev> <230560.patch.ea1cef8c0015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230560#discussion_r1186935716
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/web-ui/default.nix b/pkgs/applications/misc/ArchiSteamFarm/web-ui/default.nix
> @@ -15,20 +13,13 @@ let
> [...]
> -  inherit src;
> -
> -  # upstream isn't tagged, but we are using the latest official commit for that specific asf version (assuming both get updated at the same time)
> -  version = ArchiSteamFarm.version;
> +  npmDepsHash = "sha256-AY1DFuZkB8tOQd2FzHuNZ31rtLlWujP+3AqsMMB2BhU=";
>  
> -  nativeBuildInputs = [ pkgs.nodePackages.node-gyp-build ];
> +  nativeBuildInputs = [ nodePackages.node-gyp-build nodePackages.webpack-cli ];

I'm surprised passing these packages are required at all.
