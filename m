From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: fix AppendToName
Date: Mon, 28 Feb 2022 11:26:24 +0000
Message-ID: <161414.rc815800967@nixpkgs.nixlore.dev>
In-Reply-To: <161414.patch.fe7678ca8199@nixpkgs.nixlore.dev>
References: <161414@nixpkgs.nixlore.dev> <161414.patch.fe7678ca8199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161414#discussion_r815800967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20115,7 +20110,7 @@ with pkgs;
>  
>    sqlitecpp = callPackage ../development/libraries/sqlitecpp { };
>  
> -  sqlite-interactive = appendToName "interactive" (sqlite.override { interactive = true; }).bin;
> +  sqlite-interactive = sqlite.override { interactive = true; };

Do we need to re-add the .bin?
