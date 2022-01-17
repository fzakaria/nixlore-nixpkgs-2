From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] input-remapper: init at unstable-2022-02-09 (and add nixos module)
Date: Mon, 17 Jan 2022 10:37:21 +0000
Message-ID: <155290.rc785834671@nixpkgs.nixlore.dev>
In-Reply-To: <155290.patch.639ff4f23c31@nixpkgs.nixlore.dev>
References: <155290@nixpkgs.nixlore.dev> <155290.patch.639ff4f23c31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155290#discussion_r785834671
X-GitHub-Login: pennae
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

this is a bit unusual for a couple reasons. the default argument will never be used (since the derivation only targets linux), but more importantly optional features usually have `withX` boolean flags in the header. overriding with `null` is a valid way of doing it, but an explicit flag is usually cleaner (especially if a dependency should be added to a feature in the future).
