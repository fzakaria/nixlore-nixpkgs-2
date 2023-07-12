From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volare: init at 1.8.1.0
Date: Wed, 12 Jul 2023 20:19:28 +0000
Message-ID: <242439.rc1261683899@nixpkgs.nixlore.dev>
In-Reply-To: <242439.patch.ebe9ae8ee4b6@nixpkgs.nixlore.dev>
References: <242439@nixpkgs.nixlore.dev> <242439.patch.ebe9ae8ee4b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242439#discussion_r1261683899
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/volare/default.nix b/pkgs/applications/window-managers/volare/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +, pango, cairo, libinput, gdk-pixbuf, librsvg
> +, wlroots_0_16, wayland-protocols, libdrm
> +, nixosTests
> +# Used by the NixOS module:
> +, isNixOS ? false
> +, enableXWayland ? true, xorg
> +, systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd, systemd
> +, trayEnabled ? systemdSupport

Please format these one per line; otherwise rebasing treewides in the future will be a massive headache.

You can put two parameters on the same line if one of them is a flag which influences the other (like `systemdSupport` and `systemd`).
