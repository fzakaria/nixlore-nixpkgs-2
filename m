From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix regression in xfce alias
Date: Fri, 27 May 2022 08:43:13 +0000
Message-ID: <174886.rc883403830@nixpkgs.nixlore.dev>
In-Reply-To: <174886.patch.4ac729d48fa8@nixpkgs.nixlore.dev>
References: <174886@nixpkgs.nixlore.dev> <174886.patch.4ac729d48fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174886#discussion_r883403830
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
> @@ -207,10 +207,11 @@ lib.makeScope pkgs.newScope (self: with self; {
> [...]
> -  vte = throw "xfce.vte has been removed, use vte instead"; # added 2022-05-24
>  
>    xinitrc = xfce4-session.xinitrc; # added 2019-11-04
>  
>    thunar-bare = thunar.override { thunarPlugins = []; };  # added 2019-11-04
> +
> +  # added 2019-11-30
> +  inherit (pkgs) dconf vte;

Alternative might be moving aliases out of the scope like we do in GNOME:

https://github.com/NixOS/nixpkgs/blob/c7d36ee350647de80e07f50477c21b67efb7203f/pkgs/desktops/gnome/default.nix#L266-L267
