From: "HollowMan6" <HollowMan6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.customize-ibus: init at 78
Date: Thu, 18 Nov 2021 15:21:31 +0000
Message-ID: <146353.rc752348334@nixpkgs.nixlore.dev>
In-Reply-To: <146353.rc752223672@nixpkgs.nixlore.dev>
References: <146353@nixpkgs.nixlore.dev> <146353.rc752223672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146353#discussion_r752348334
X-GitHub-Login: HollowMan6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/customize-ibus/default.nix b/pkgs/desktops/gnome/extensions/customize-ibus/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, stdenv, fetchFromGitHub, gnome, gettext, glib, ibus }:

Thanks for your suggestions!

> If the dependency is required for the extension to work at all, we usually patch the source paths to hard-code against ${ibus}/bin/ibus or something.

Actually the extension uses some features in GNOME https://github.com/openSUSE/Customize-IBus/blob/aae8df8281834fd4aa641e725f99a1aa47c9d50a/customize-ibus%40hollowman.ml/extension.js#L30-L35 that need IBus to be available https://gitlab.gnome.org/GNOME/gnome-shell/-/blob/main/js/misc/ibusManager.js . Make source patches only to the extension itself won‘t help. I guess the only way to solve this issue is to explicitly specify the dependency.
