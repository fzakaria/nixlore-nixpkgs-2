From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos/cinnamon: init
Date: Sun, 06 Sep 2020 18:32:24 +0000
Message-ID: <97256.rc484100699@nixpkgs.nixlore.dev>
In-Reply-To: <97256.rc484088238@nixpkgs.nixlore.dev>
References: <97256@nixpkgs.nixlore.dev> <97256.rc484088238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97256#discussion_r484100699
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/xapps/default.nix b/pkgs/desktops/cinnamon/xapps/default.nix
> @@ -77,16 +74,14 @@ stdenv.mkDerivation rec {
>    ];
>  
>    postPatch = ''
> -    chmod +x schemas/meson_install_schemas.py # patchShebangs requires executable file
> +    sed ${stdenv.lib.escapeShellArg "/dbus_services_dir = .*/{n;d}"} -i meson.build

https://github.com/linuxmint/xapp/pull/110
