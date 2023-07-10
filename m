From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2kart: 1.3 -> 1.6
Date: Mon, 10 Jul 2023 01:45:05 +0000
Message-ID: <242537.rc1257629274@nixpkgs.nixlore.dev>
In-Reply-To: <242537.rc1257571450@nixpkgs.nixlore.dev>
References: <242537@nixpkgs.nixlore.dev> <242537.rc1257571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242537#discussion_r1257629274
X-GitHub-Login: donovanglover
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

Can you explain? I can't remove `finalAttrs` since stdenv doesn't use `rec`
