From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2kart: 1.3 -> 1.6
Date: Tue, 11 Jul 2023 15:08:33 +0000
Message-ID: <242537.rc1259884391@nixpkgs.nixlore.dev>
In-Reply-To: <242537.rc1257571450@nixpkgs.nixlore.dev>
References: <242537@nixpkgs.nixlore.dev> <242537.rc1257571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242537#discussion_r1259884391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/srb2kart/default.nix b/pkgs/games/srb2kart/default.nix
> @@ -50,39 +73,46 @@ in stdenv.mkDerivation rec {
> [...]
> -    ./wadlocation.patch
> +  # Desktop icon
> +  desktopItems = [
> +    (makeDesktopItem rec {
> +      name = "Sonic Robo Blast 2 Kart";
> +      exec = finalAttrs.pname;
> +      icon = finalAttrs.pname;
> +      comment = finalAttrs.meta.description;

```suggestion
      comment = "kart racing mod based on Sonic Robo Blast 2";
```
kinda duplicatd with meta.description, maybe we find something shorter or more fitting for the desktop icon but so we avoid triggering rebuilds when meta is changed
