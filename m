From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xiphos: 4.1.0 -> 4.2.1
Date: Wed, 12 Jan 2022 20:30:09 +0000
Message-ID: <154796.rc783421409@nixpkgs.nixlore.dev>
In-Reply-To: <154796.patch.869684264137@nixpkgs.nixlore.dev>
References: <154796@nixpkgs.nixlore.dev> <154796.patch.869684264137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154796#discussion_r783421409
X-GitHub-Login: AndersonTorres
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

Many questions I will arise here.

1. If this is "the same patch" (in the sense of "the modifications are the same"), then you should use `fetchpatch` instead of copy-paste vendoring the patch here in Nixpkgs. There is a possible exception, if the patch will be needed forever (read 3).
2. Put a descriptive reason why this patch is needed.
3. Is there a possibility this patch will be upstreamed? If so, comment with something like "remove this when next version arrives".
