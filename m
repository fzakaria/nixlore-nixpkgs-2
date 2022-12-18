From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroarch: add with{Assets,CoreInfo} options, libretro: unstable-2022-11-21 -> unstable-2022-12-20
Date: Sun, 18 Dec 2022 15:41:06 +0000
Message-ID: <206707.rc1051623445@nixpkgs.nixlore.dev>
In-Reply-To: <206707.patch.65cc2bb933ac@nixpkgs.nixlore.dev>
References: <206707@nixpkgs.nixlore.dev> <206707.patch.65cc2bb933ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206707#discussion_r1051623445
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/wrapper.nix b/pkgs/applications/emulators/retroarch/wrapper.nix
> @@ -1,13 +1,30 @@
> [...]
>  , symlinkJoin
>  , writeTextDir
> -, cores ? [ ]
>  }:
>  
>  let
> +  retroarch' = retroarch.overrideAttrs (old: {
> +    patches = (old.patches or [ ]) ++ [

```suggestion
    patches = old.patches or [ ] ++ [
```
you don't need them here
