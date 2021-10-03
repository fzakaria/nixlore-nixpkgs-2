From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Waydroid
Date: Sun, 03 Oct 2021 16:46:26 +0000
Message-ID: <140200.rc720855000@nixpkgs.nixlore.dev>
In-Reply-To: <140200.patch.0aeb28e566ed@nixpkgs.nixlore.dev>
References: <140200@nixpkgs.nixlore.dev> <140200.patch.0aeb28e566ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140200#discussion_r720855000
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgbinder/default.nix b/pkgs/development/libraries/libgbinder/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    "INSTALL_PKGCONFIG_DIR=$(dev)/lib/pkgconfig"
> +  ];
> +
> +  installTargets = [ "install" "install-dev" ];
> +
> +  postInstall = ''
> +    sed -i -e "s@includedir=/usr@includedir=$dev@g" $dev/lib/pkgconfig/$pname.pc
> +    sed -i -e "s@Cflags: @Cflags: $(pkg-config --cflags libglibutil) @g" $dev/lib/pkgconfig/$pname.pc

Maybe $PKG_CONFIG would be better here
