From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm.ui: use buildNpmPackage
Date: Sun, 07 May 2023 22:39:32 +0000
Message-ID: <230560.rc1186924522@nixpkgs.nixlore.dev>
In-Reply-To: <230560.patch.ea1cef8c0015@nixpkgs.nixlore.dev>
References: <230560@nixpkgs.nixlore.dev> <230560.patch.ea1cef8c0015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230560#discussion_r1186924522
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/web-ui/default.nix b/pkgs/applications/misc/ArchiSteamFarm/web-ui/default.nix
> @@ -1,10 +1,8 @@
> [...]
> -let
> -  nodePackages = import ./node-composition.nix {
> -    inherit pkgs nodejs;
> -    inherit (stdenv.hostPlatform) system;
> -  };
> +buildNpmPackage {
> +  pname = "asf-ui";
> +  version = ArchiSteamFarm.version;

```suggestion
  inherit (ArchiSteamFarm) version;
```
