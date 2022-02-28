From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: fix AppendToName
Date: Mon, 28 Feb 2022 12:10:50 +0000
Message-ID: <161414.rc815833453@nixpkgs.nixlore.dev>
In-Reply-To: <161414.rc815800967@nixpkgs.nixlore.dev>
References: <161414@nixpkgs.nixlore.dev> <161414.rc815800967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161414#discussion_r815833453
X-GitHub-Login: Stunkymonkey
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

good catch. should be fixed now
