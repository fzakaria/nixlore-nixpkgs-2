From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm.ui: use buildNpmPackage
Date: Tue, 09 May 2023 00:35:16 +0000
Message-ID: <230560.rc1188009556@nixpkgs.nixlore.dev>
In-Reply-To: <230560.rc1188008442@nixpkgs.nixlore.dev>
References: <230560@nixpkgs.nixlore.dev> <230560.rc1188008442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230560#discussion_r1188009556
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/web-ui/default.nix b/pkgs/applications/misc/ArchiSteamFarm/web-ui/default.nix
> @@ -15,20 +13,15 @@ let
> [...]
> +    cp -rv dist/* $out/
>  
> -  postInstall = ''
> -    patchShebangs node_modules/
> -    npm run build
> -    cp -r $out/lib/node_modules/asf-ui/dist $out/lib/dist
> -    rm -rf $out/lib/node_modules/
> +    runHook preInstall

Good eyes 😅
