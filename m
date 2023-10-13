From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] papermc: 1.20.1.83 -> 1.20.2.223
Date: Fri, 13 Oct 2023 23:58:57 +0000
Message-ID: <256981.rc1358981974@nixpkgs.nixlore.dev>
In-Reply-To: <256981.patch.fd5591921ffa@nixpkgs.nixlore.dev>
References: <256981@nixpkgs.nixlore.dev> <256981.patch.fd5591921ffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256981#discussion_r1358981974
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/papermc/default.nix b/pkgs/games/papermc/default.nix
> @@ -1,39 +1,52 @@
> [...]
> -    buildNum = builtins.elemAt (lib.versions.splitVersion version) 3;
> -  in fetchurl {
> -    url = "https://papermc.io/api/v2/projects/paper/versions/${mcVersion}/builds/${buildNum}/downloads/paper-${mcVersion}-${buildNum}.jar";
> -    sha256 = "sha256-HQpc3MOXa1wkXqgm9ciQj04FUIyuupnYiu+2RZ/sXE4=";
> -  };
> +  version = "1.20.2.234";
> +in
> +stdenvNoCC.mkDerivation {

A benefit of `mkDerivation` is that the following scheme ensures consistent overriding.

https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#recursive-attributes-in-mkderivation-mkderivation-recursive-attributes

Basically, you need to put `pname` and `version` in `mkDerivation (finalAttrs: { })`, and use `finalAttrs.version` to refer to them in `src` or other places.
