From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bump yabridge: 3.3.1 -> 3.5.2; also add bitbridge support
Date: Thu, 12 Aug 2021 13:05:07 +0000
Message-ID: <133575.rc687692218@nixpkgs.nixlore.dev>
In-Reply-To: <133575.patch.360ec7f9f291@nixpkgs.nixlore.dev>
References: <133575@nixpkgs.nixlore.dev> <133575.patch.360ec7f9f291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133575#discussion_r687692218
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/yabridge/default.nix b/pkgs/tools/audio/yabridge/default.nix
> @@ -118,11 +120,16 @@ in stdenv.mkDerivation rec {
>      "-Dtomlplusplus:BUILD_TESTS=disabled"
>    ];
>  
> +  preConfigure = ''
> +    sed -i "214s|xcb.*|xcb_32bit_dep = winegcc.find_library('xcb', dirs: [ '${lib.getLib pkgsi686Linux.xorg.libxcb}/lib', ])|" meson.build
> +    sed -i "192 i '${lib.getLib pkgsi686Linux.boost}/lib'," meson.build
> +  '';
> +

Wow, this workaround is simpler than I thought! Thanks for looking into this :heart:
