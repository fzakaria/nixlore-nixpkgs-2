From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_40_=E2=86=92_41?=
Date: Wed, 29 Sep 2021 21:50:55 +0000
Message-ID: <139144.rc718910536@nixpkgs.nixlore.dev>
In-Reply-To: <139144.rc718901297@nixpkgs.nixlore.dev>
References: <139144@nixpkgs.nixlore.dev> <139144.rc718901297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139144#discussion_r718910536
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsoup/3.x.nix b/pkgs/development/libraries/libsoup/3.x.nix
> @@ -0,0 +1,102 @@
> [...]
> +    "-Dsysprof=disabled"
> +  ];
> +
> +  # TODO: For some reason the pkg-config setup hook does not pick this up.
> +  PKG_CONFIG_PATH = "${libnghttp2.dev}/lib/pkgconfig";
> +
> +  # HSTS tests fail.
> +  doCheck = false;

Not without patching those test declarations out. https://github.com/mesonbuild/meson/issues/6999
