From: "magnouvean" <magnouvean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] somebar: init at 1.0.0
Date: Thu, 28 Jul 2022 16:20:30 +0000
Message-ID: <183164.rc932443089@nixpkgs.nixlore.dev>
In-Reply-To: <183164.rc932280663@nixpkgs.nixlore.dev>
References: <183164@nixpkgs.nixlore.dev> <183164.rc932280663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183164#discussion_r932443089
X-GitHub-Login: magnouvean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/somebar/default.nix b/pkgs/applications/misc/somebar/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    url = "https://git.sr.ht/~raphi/somebar/archive/${version}.tar.gz";
> +    sha256 = "sha256-lCBjnwUeJ4R6jVy36KjFkUG7pn6WYA+Xkb0l43Fc0Mw=";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pango pkg-config wayland wayland-protocols ];
> +
> +  # Allow for custom patches
> +  inherit patches;

> Is there a reason to do it explicitly for this package? Overrides should work for patches without it. See here for an example https://ryantm.github.io/nixpkgs/using/overrides/

I was inspired by the [dwm](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/window-managers/dwm/default.nix#L34) package, which does it this way. The thought is that instead of using normal overrides, you instead use overrideAttrs. I already implemented the `conf` variable to be able to be overriden by overrideAttrs, so the user can override the config file path which often is needed.
