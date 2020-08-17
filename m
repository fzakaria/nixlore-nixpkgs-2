From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foot: init at 1.4.4
Date: Mon, 17 Aug 2020 12:54:58 +0000
Message-ID: <95596.rc471458355@nixpkgs.nixlore.dev>
In-Reply-To: <95596.rc471265085@nixpkgs.nixlore.dev>
References: <95596@nixpkgs.nixlore.dev> <95596.rc471265085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95596#discussion_r471458355
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/foot/default.nix b/pkgs/applications/misc/foot/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  buildInputs = [ fontconfig freetype pixman wayland libxkbcommon fcft pkg-config ];
> +
> +  # recommended build flags for foot as per INSTALL.md
> +  preConfigure = ''
> +    export CFLAGS+="-O3 -fno-plt"
> +  '';
> +
> +  mesonFlags = [ "--buildtype=release" "-Db_lto=true" ];

I checked and it doesn't seem like it is added (unless its a meson default behavior maybe):
https://github.com/NixOS/nixpkgs/blob/914b9788fd18a0eb908c7bf630cb206f5dabd25e/pkgs/development/tools/build-managers/meson/setup-hook.sh#L9-L17

Enabled the tests for fcft in 5bb0129062e05655d3408ebdc5e3a27141cefd83, good catch!
