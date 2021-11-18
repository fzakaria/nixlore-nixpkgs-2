From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.customize-ibus: init at 78
Date: Thu, 18 Nov 2021 16:33:24 +0000
Message-ID: <146353.rc752420091@nixpkgs.nixlore.dev>
In-Reply-To: <146353.rc752223672@nixpkgs.nixlore.dev>
References: <146353@nixpkgs.nixlore.dev> <146353.rc752223672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146353#discussion_r752420091
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/customize-ibus/default.nix b/pkgs/desktops/gnome/extensions/customize-ibus/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, stdenv, fetchFromGitHub, gnome, gettext, glib, ibus }:

We do not need to do anything about the GNOME Shell dependencies as extensions run in Shell context.

Regarding imports, we only need to care about typelibs

https://github.com/openSUSE/Customize-IBus/blob/aae8df8281834fd4aa641e725f99a1aa47c9d50a/customize-ibus%40hollowman.ml/extension.js#L8-L9

but as these are already pulled in by GNOME Shell, they are guaranteed to be available.

What needs to be patched however is spawning commands that are not normally available on `PATH` like:

https://github.com/openSUSE/Customize-IBus/blob/aae8df8281834fd4aa641e725f99a1aa47c9d50a/customize-ibus%40hollowman.ml/extension.js#L2983

Though `notify-send` should probably be replaced by `GNotification` or even some more reasonable UI.
