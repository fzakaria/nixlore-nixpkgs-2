From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Sun, 18 Jun 2023 19:49:15 +0000
Message-ID: <234615.rc1233368038@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1233339917@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1233339917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1233368038
X-GitHub-Login: linsui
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

I thought it's easier to put this into let in instead of write finalAttrs everywhere.
