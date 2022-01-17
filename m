From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] input-remapper: init at unstable-2022-02-09 (and add nixos module)
Date: Mon, 17 Jan 2022 17:27:24 +0000
Message-ID: <155290.rc786200839@nixpkgs.nixlore.dev>
In-Reply-To: <155290.rc785834671@nixpkgs.nixlore.dev>
References: <155290@nixpkgs.nixlore.dev> <155290.rc785834671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155290#discussion_r786200839
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +, python3
> +, pkgconfig
> +, wrapGAppsHook
> +, gettext
> +, gtk3
> +, glib
> +, gobject-introspection
> +, xmodmap ? null # safe to override to null if you don't want xmodmap support

How do I cleanly make xmodmap end up as null when withXmodmap is false?

`let xmodmapOrNull = if withXmodmap then xmodmap else null; in` and then change all the references to `xmodmap` to use `xmodmapOrNull`?
