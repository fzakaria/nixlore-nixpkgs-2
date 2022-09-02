From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lots of cross fixes
Date: Fri, 02 Sep 2022 16:47:00 +0000
Message-ID: <189397.rc961856746@nixpkgs.nixlore.dev>
In-Reply-To: <189397.patch.da9a9a440415@nixpkgs.nixlore.dev>
References: <189397@nixpkgs.nixlore.dev> <189397.patch.da9a9a440415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189397#discussion_r961856746
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/gnome-logs/default.nix b/pkgs/desktops/gnome/apps/gnome-logs/default.nix
> @@ -58,6 +58,23 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      chmod +x meson_post_install.py
>      patchShebangs meson_post_install.py
> +
> +    # for some reason upstream does the following instead of using meson builtins
> +    # TODO: tell upstream to use meson builtins / remove the duplicate check
> +
> +    # dependency('pkg-config', version : '>= 0.24')

Likely a remnant from porting from autotools: https://gitlab.gnome.org/GNOME/gnome-logs/-/blame/e0a8ab855f4ea318f2d2c5dfb1b314ac2702c987/meson.build#L56
