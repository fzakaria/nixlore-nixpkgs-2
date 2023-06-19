From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Mon, 19 Jun 2023 05:06:37 +0000
Message-ID: <234615.rc1233530672@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1233339917@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1233339917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1233530672
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gdm/default.nix b/pkgs/desktops/gnome/core/gdm/default.nix
> @@ -151,13 +159,7 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  # HACK: We want to install configuration files to $out/etc
> -  # but GDM should read them from /etc on a NixOS system.
> -  # With autotools, it was possible to override Make variables
> -  # at install time but Meson does not support this
> -  # so we need to convince it to install all files to a temporary
> -  # location using DESTDIR and then move it to proper one in postInstall.
> -  DESTDIR = "${placeholder "out"}/dest";

Ah, the `postInstall`. It should not really be interpolating the value in the first place, picking it up from the environment `$DESTDIR` should be sufficient).
