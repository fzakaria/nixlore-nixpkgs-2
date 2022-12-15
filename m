From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request] Seahorse Nautilus extension
Date: Thu, 15 Dec 2022 19:05:18 +0000
Message-ID: <189671.c1353572998@nixpkgs.nixlore.dev>
In-Reply-To: <189671@nixpkgs.nixlore.dev>
References: <189671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189671#issuecomment-1353572998
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For testing, you can run `NAUTILUS_4_EXTENSION_DIR=$(nix-build -A seahorse-nautilus)/lib/nautilus/extensions-4 nautilus` (make sure nautilus process is not running).

For the settings, you will need to do [some patching](https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-unwrappable-package-gsettings-c).

These two files specifically:

https://gitlab.gnome.org/GNOME/seahorse-nautilus/-/blob/d59dc92f4f703b734dac82ce0c186c1751133df5/tool/seahorse-tool.c#L710
https://gitlab.gnome.org/GNOME/seahorse-nautilus/-/blob/d59dc92f4f703b734dac82ce0c186c1751133df5/tool/seahorse-widget.c#L107

Ideally, we would use `glib.mkHardcodeGsettingsPatch` like e.g. [evolution-data-server does](https://github.com/NixOS/nixpkgs/blob/2ce4eabb037cc97f6a01c5750e7216fe614331f7/pkgs/desktops/gnome/core/evolution-data-server/default.nix#L153-L163) but that does not currently support `g_settings_new_with_path` so the patch will need to be created manually until it does.
