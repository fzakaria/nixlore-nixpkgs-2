From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] input-remapper: init at unstable-2022-02-09 (and add nixos module)
Date: Mon, 17 Jan 2022 17:56:44 +0000
Message-ID: <155290.rc786215765@nixpkgs.nixlore.dev>
In-Reply-To: <155290.rc785834671@nixpkgs.nixlore.dev>
References: <155290@nixpkgs.nixlore.dev> <155290.rc785834671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155290#discussion_r786215765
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

most derivations we've seen so far wouldn't do that, they'd put an `] ++ optional withXmodmap xmodmap ++ [` in place of `xmodmap` in dependency lists. if there's more than one occurrence we'd do much the same as you suggested but with lists, ie
```
let
  maybeXmodmap = optional withXmodmap xmodmap;
in ...
```

however your approach is also fine, it's just a little less future-proof if the input-remapper author decides to add additional dependencies for xmodmap support. :) if that's not likely there's nothing wrong with doing it like you have
