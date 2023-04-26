From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-fprintd: init at unstable-20230130
Date: Wed, 26 Apr 2023 20:27:25 +0000
Message-ID: <226519.rc1178361631@nixpkgs.nixlore.dev>
In-Reply-To: <226519.patch.7b301d1f3301@nixpkgs.nixlore.dev>
References: <226519@nixpkgs.nixlore.dev> <226519.patch.7b301d1f3301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226519#discussion_r1178361631
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/lock-fprintd.nix b/pkgs/applications/window-managers/sway/lock-fprintd.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "swaylock-fprintd";
> +    rev = "ffd639a785df0b9f39e9a4d77b7c0d7ba0b8ef79";
> +    hash = "sha256-2VklrbolUV00djPt+ngUyU+YMnJLAHhD+CLZD1wH4ww=";
> +  };
> +
> +  postPatch = ''
> +    sed -i fingerprint/meson.build \
> +      -e 's|/usr/share/dbus-1/interfaces/|'${ fprintd }'/share/dbus-1/interfaces/|'

Using the `substituteInPlace` helper for this should be better as it prints a warning if there's no match. Submitting a patch with a generic solution to upstream would be even better (I didn't look into it but meson should be able to handle this properly).
