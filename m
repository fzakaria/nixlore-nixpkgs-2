From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamPackages.steam: 1.0.0.69 -> 1.0.0.70
Date: Thu, 22 Apr 2021 16:11:07 +0000
Message-ID: <120014.rc618542074@nixpkgs.nixlore.dev>
In-Reply-To: <120014.rc617142646@nixpkgs.nixlore.dev>
References: <120014@nixpkgs.nixlore.dev> <120014.rc617142646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120014#discussion_r618542074
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/steam.nix b/pkgs/games/steam/steam.nix
> @@ -2,15 +2,15 @@
> [...]
> +  version = "1.0.0.70";
>  
>  in stdenv.mkDerivation {
>    pname = "steam-original";
>    inherit version;
>  
>    src = fetchurl {
>      url = "https://repo.steampowered.com/steam/pool/steam/s/steam/steam_${version}.tar.gz";

Steam keeps an archive of all stable releases at <https://repo.steampowered.com/steam/archive/stable/>. They keep an archive off **all** releases at <https://repo.steampowered.com/steam/archive/precise/>. The stable archive is recommended. The `pool/` URL only contains the latest stable and beta, we shouldn't use those URLs, as they are frequently removed. You can read about all of this at <https://repo.steampowered.com/steam/>.
