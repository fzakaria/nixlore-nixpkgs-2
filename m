From: "pcs3rd" <pcs3rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [Backport release-23.05] Add packages
Date: Fri, 02 Jun 2023 20:37:52 +0000
Message-ID: <235645.rc1214815803@nixpkgs.nixlore.dev>
In-Reply-To: <235645.rc1214800589@nixpkgs.nixlore.dev>
References: <235645@nixpkgs.nixlore.dev> <235645.rc1214800589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235645#discussion_r1214815803
X-GitHub-Login: pcs3rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/artwork/firewatch/default.nix b/pkgs/desktops/gnome/artwork/firewatch/default.nix
> @@ -0,0 +1,230 @@
> [...]
> +  pname = "wallpaper-firewatch";
> +<<<<<<< HEAD
> +  version = "2.1";
> +=======
> +  version = "0.1";
> +>>>>>>> a11990b425c31bde2882fa77d926db610b5b563f
> +  src = fetchzip {
> +    url = "https://cdn.manishk.dev/Firewatch.zip";

The upstream repo doesn't include the resources.
[install.sh](https://github.com/manishprivet/dynamic-gnome-wallpapers/blob/c953f3d876187b910eb540f6a457465c6788245b/install.sh#L63) uses string substitution to download depending on "download code", which is just the filename.   
If the following is undesired, I can mirror said resources and guarantee they will never change.     

The repo author appears to have left it this way for a while
