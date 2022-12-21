From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk: backport fix for correctly render cursors
Date: Wed, 21 Dec 2022 18:02:50 +0000
Message-ID: <207113.rc1054682536@nixpkgs.nixlore.dev>
In-Reply-To: <207113.patch.867b8134d861@nixpkgs.nixlore.dev>
References: <207113@nixpkgs.nixlore.dev> <207113.patch.867b8134d861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207113#discussion_r1054682536
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -80,6 +80,16 @@ stdenv.mkDerivation rec {
> [...]
>  
> +    # Gtk based programs will not render cursors correctly
> +    # without the following patch
> +    # https://gitlab.gnome.org/GNOME/gtk/-/commit/3f1536632f682c355d0c3abe1afc80cf975c2cce
> +    (fetchpatch2 {
> +      url = "https://gitlab.gnome.org/GNOME/gtk/-/commit/3f1536632f682c355d0c3abe1afc80cf975c2cce.patch";
> +      includes = [
> +        "gdk/wayland/gdkdisplay-wayland.c"

Why `includes`? There are no other files in the patch.
