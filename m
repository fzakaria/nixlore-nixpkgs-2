From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: Install the wallpapers by default and use them on NixOS
Date: Fri, 14 May 2021 14:43:07 +0000
Message-ID: <122995.rc632577399@nixpkgs.nixlore.dev>
In-Reply-To: <122995.patch.83265a850dea@nixpkgs.nixlore.dev>
References: <122995@nixpkgs.nixlore.dev> <122995.patch.83265a850dea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122995#discussion_r632577399
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -44,7 +47,6 @@ stdenv.mkDerivation rec {
>    ];
>  
>    mesonFlags = [
> -    "-Ddefault-wallpaper=false"

I also considered `"-Ddefault-wallpaper=${boolToString isNixOS}"` but I think the best approach might be to add a `wallpaper` output (and add that to the NixOS module - which makes it still difficult to override but 5 MB are hopefully not that bad - or we keep it as it is).
