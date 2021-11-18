From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.customize-ibus: init at 78
Date: Thu, 18 Nov 2021 14:10:39 +0000
Message-ID: <146353.rc752277654@nixpkgs.nixlore.dev>
In-Reply-To: <146353.rc752223672@nixpkgs.nixlore.dev>
References: <146353@nixpkgs.nixlore.dev> <146353.rc752223672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146353#discussion_r752277654
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/customize-ibus/default.nix b/pkgs/desktops/gnome/extensions/customize-ibus/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, stdenv, fetchFromGitHub, gnome, gettext, glib, ibus }:

If the dependency is required for the extension to work at all, we usually patch the source paths to hard-code against `${ibus}/bin/ibus` or something.

Also, if this is the only issue with this extension, you may be able to get things to work by overriding the automatically packaged extension in `extensionOverride.nix` instead of doing a full manual package.
