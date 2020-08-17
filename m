From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foot: init at 1.4.4
Date: Mon, 17 Aug 2020 06:53:21 +0000
Message-ID: <95596.rc471265085@nixpkgs.nixlore.dev>
In-Reply-To: <95596.patch.18aeaaeccd80@nixpkgs.nixlore.dev>
References: <95596@nixpkgs.nixlore.dev> <95596.patch.18aeaaeccd80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95596#discussion_r471265085
X-GitHub-Login: doronbehar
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

I *think Nix' meson setup hook sets this build release flags by default. Also, could try enabling tests? https://codeberg.org/dnkl/fcft/src/branch/master/meson.build#L99
