From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 16:32:29 +0000
Message-ID: <216245.rc2687178830@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2687178830
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/howdy/package.nix b/pkgs/by-name/ho/howdy/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +  pam,
> +  python3,
> +}:
> +
> +let
> +  inherit (lib.attrsets) mapAttrsToList;
> +  inherit (lib.lists) concatLists;
> +  inherit (lib.strings) concatStrings mesonBool mesonOption;

You know, you can use e.g `lib.mapAttrsToList` without the middle `.attrsets` or `.lists` or `.strings`. Since these are used just once or twice, I'd clean up completely the `let in`.
