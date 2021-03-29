From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland: 1.20.10 -> 21.1.1
Date: Mon, 29 Mar 2021 15:28:36 +0000
Message-ID: <115552.rc603392369@nixpkgs.nixlore.dev>
In-Reply-To: <115552.patch.c7ddfc0760ee@nixpkgs.nixlore.dev>
References: <115552@nixpkgs.nixlore.dev> <115552.patch.c7ddfc0760ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115552#discussion_r603392369
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/xwayland.nix b/pkgs/servers/x11/xorg/xwayland.nix
> @@ -1,37 +1,31 @@
> [...]
> -    "--with-xkb-path=${xkeyboard_config}/etc/X11/xkb"
> -    "--with-xkb-output=$(out)/share/X11/xkb/compiled"
> +  mesonFlags = [
> +    "-Dxwayland-eglstream=true"
> +    "-Ddefault-font-path=${defaultFontPath}"
> +    "-Dxkb_bin_dir=${xkbcomp}/bin"
> +    "-Dxkb_dir=${xkeyboard_config}/etc/X11/xkb"
> +    "-Dxkb_output_dir=$(out)/share/X11/xkb/compiled"

```suggestion
    "-Dxkb_output_dir=${placeholder "out"}/share/X11/xkb/compiled"
```
