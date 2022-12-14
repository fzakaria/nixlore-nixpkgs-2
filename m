From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request] Seahorse Nautilus extension
Date: Wed, 14 Dec 2022 12:23:38 +0000
Message-ID: <189671.c1351251886@nixpkgs.nixlore.dev>
In-Reply-To: <189671@nixpkgs.nixlore.dev>
References: <189671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189671#issuecomment-1351251886
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1- I can't understand how can I handle the install part (after building)

The module will be installed automatically:

https://gitlab.gnome.org/GNOME/seahorse-nautilus/-/blob/d59dc92f4f703b734dac82ce0c186c1751133df5/nautilus-ext/meson.build#L15

The path is determined here:

https://gitlab.gnome.org/GNOME/seahorse-nautilus/-/blob/d59dc92f4f703b734dac82ce0c186c1751133df5/meson.build#L38

Currently, it is being unconditionally installed into nautilus’s prefix, which of course it cannot write to, since Nix store paths are immutable. Instead, it should be installed into this package’s prefix as follows:

https://gitlab.gnome.org/GNOME/nautilus-python/-/blob/0b68c283292d8f518d1e6bcef259ae77f529435b/meson.build#L27

See also https://www.bassi.io/articles/2018/03/15/pkg-config-and-paths/

> 2- how can I add or link the output to nautilus derivation output

You do not need to. You will install the extension package with `environment.systemPackages` and the GNOME module will make Nautilus pick it up:

https://github.com/NixOS/nixpkgs/blob/fc9bff20b4700e91b23bd4e4da2cb19e4a9c3b2f/nixos/modules/services/x11/desktop-managers/gnome.nix#L523
