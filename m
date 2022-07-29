From: "magnouvean" <magnouvean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] somebar: init at 1.0.0
Date: Fri, 29 Jul 2022 19:54:08 +0000
Message-ID: <183164.rc933577054@nixpkgs.nixlore.dev>
In-Reply-To: <183164.rc932280663@nixpkgs.nixlore.dev>
References: <183164@nixpkgs.nixlore.dev> <183164.rc932280663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183164#discussion_r933577054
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

Actually, I think I just realized I might have mixed overrideAttrs with overrides, and thus I think you are right that this isn't needed. I have removed this section in the latest commit (with the current version there are basically no patches avaliable anyway so this isn't needed for now anyway).
