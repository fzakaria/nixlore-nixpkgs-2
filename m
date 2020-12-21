From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steamPackages.steam: 1.0.0.61 -> 1.0.0.68
Date: Mon, 21 Dec 2020 00:23:26 +0000
Message-ID: <107295.rc546458353@nixpkgs.nixlore.dev>
In-Reply-To: <107295.patch.0a253b8f09ca@nixpkgs.nixlore.dev>
References: <107295@nixpkgs.nixlore.dev> <107295.patch.0a253b8f09ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107295#discussion_r546458353
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -43,12 +44,14 @@ let
>        ++ lib.optional withPrimus primus
>        ++ extraPkgs pkgs;
>  
> -  ldPath = map (x: "/steamrt/${steam-runtime-wrapped.arch}/" + x) steam-runtime-wrapped.libs
> -           ++ lib.optionals (steam-runtime-wrapped-i686 != null) (map (x: "/steamrt/${steam-runtime-wrapped-i686.arch}/" + x) steam-runtime-wrapped-i686.libs);
> +  ldPath = lib.optionals stdenv.is64bit [ "/lib64"]

Please add a whitespace after `"lib64"`. Just to be consistent. :)
