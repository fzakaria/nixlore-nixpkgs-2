From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm.ui: use buildNpmPackage
Date: Sun, 07 May 2023 23:55:55 +0000
Message-ID: <230560.rc1186935640@nixpkgs.nixlore.dev>
In-Reply-To: <230560.patch.ea1cef8c0015@nixpkgs.nixlore.dev>
References: <230560@nixpkgs.nixlore.dev> <230560.patch.ea1cef8c0015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230560#discussion_r1186935640
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/web-ui/default.nix b/pkgs/applications/misc/ArchiSteamFarm/web-ui/default.nix
> @@ -15,20 +13,13 @@ let
> [...]
> -  postInstall = ''
> -    patchShebangs node_modules/
> -    npm run build
> -    cp -r $out/lib/node_modules/asf-ui/dist $out/lib/dist
> -    rm -rf $out/lib/node_modules/
> +  installPhase = ''
> +    mkdir $out
> +    cp -rv dist/* $out/

```suggestion
    runHook preInstall
    mkdir $out
    cp -rv dist/* $out/
    runHook preInstall
```

Always run pre and post hooks when overriding the phase.
