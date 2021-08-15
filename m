From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ballerburg: include desktop file and icon
Date: Sun, 15 Aug 2021 09:37:11 +0000
Message-ID: <133792.rc689061071@nixpkgs.nixlore.dev>
In-Reply-To: <133792.patch.b40971db7fc3@nixpkgs.nixlore.dev>
References: <133792@nixpkgs.nixlore.dev> <133792.patch.b40971db7fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133792#discussion_r689061071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ballerburg/default.nix b/pkgs/games/ballerburg/default.nix
> @@ -9,10 +9,40 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  nativeBuildInputs = [ cmake ];
> +  icon = fetchurl {
> +    url = "https://baller.tuxfamily.org/king.png";
> +    sha256 = "1xq2h87s648wjpjl72ds3xnnk2jp8ghbkhjzh2g4hpkq2zdz90hy";
> +  };
> +
> +  desktopItem = makeDesktopItem {

This should use copyDesktopItems.
