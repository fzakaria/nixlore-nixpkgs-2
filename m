From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xiphos: 4.1.0 -> 4.2.1
Date: Thu, 13 Jan 2022 12:21:30 +0000
Message-ID: <154796.rc783907790@nixpkgs.nixlore.dev>
In-Reply-To: <154796.rc783421409@nixpkgs.nixlore.dev>
References: <154796@nixpkgs.nixlore.dev> <154796.rc783421409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154796#discussion_r783907790
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-2/platform/gtkhtml/4.x.nix b/pkgs/desktops/gnome-2/platform/gtkhtml/4.x.nix
> @@ -1,16 +1,23 @@
> [...]
> -
>    propagatedBuildInputs = [ gsettings-desktop-schemas gtk3 gnome-icon-theme GConf ];
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ intltool enchant isocodes ];
> +  buildInputs = [ intltool enchant isocodes autoreconfHook ];
> +
> +  patches = [
> +    # Same patch as in AUR, but different format: https://aur.archlinux.org/cgit/aur.git/tree/enchant-2.patch?h=gtkhtml4-git

I had problems with the remote patch until I found out I had to add `patchFlags = [ "-p0" ];`
