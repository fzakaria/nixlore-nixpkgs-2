From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thermald: 2.2 -> 2.3
Date: Wed, 16 Sep 2020 12:02:47 +0000
Message-ID: <97469.rc489382651@nixpkgs.nixlore.dev>
In-Reply-To: <97469.rc489332638@nixpkgs.nixlore.dev>
References: <97469@nixpkgs.nixlore.dev> <97469.rc489332638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97469#discussion_r489382651
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/thermald/default.nix b/pkgs/tools/system/thermald/default.nix
> @@ -1,26 +1,48 @@
> [...]
> +    upower
> +  ];
>  
> -  preConfigure = ''
> -    export PKG_CONFIG_PATH="${dbus.dev}/lib/pkgconfig:$PKG_CONFIG_PATH"
> -    ./autogen.sh
> -  '';
> +  preConfigure = "./autogen.sh";

[`autoreconfHook`](https://github.com/NixOS/nixpkgs/blob/aaf1331bca72b60750bb69624a37f2aa81063e05/pkgs/build-support/setup-hooks/autoreconf.sh) just runs `autoreconf -vfi`, which might not be sufficient in some projects. (Does it run `gtkdocize` like `autogen.sh` does? Is that necessary?)
