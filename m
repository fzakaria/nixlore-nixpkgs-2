From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: 20210127 -> 20210412, switch to meson
Date: Fri, 07 May 2021 19:06:17 +0000
Message-ID: <122086.rc628448519@nixpkgs.nixlore.dev>
In-Reply-To: <122086.patch.28f2476fe41f@nixpkgs.nixlore.dev>
References: <122086@nixpkgs.nixlore.dev> <122086.patch.28f2476fe41f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122086#discussion_r628448519
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/arc/default.nix b/pkgs/data/themes/arc/default.nix
> @@ -11,19 +12,30 @@
>  , cinnamon
>  }:
>  
> -stdenv.mkDerivation rec {
> +let
> +  transparency = false;
> +
> +  optThemes = "cinnamon,gnome-shell,gtk2,gtk3,plank,xfwm";

pulling these all out like this was probably overkill.
