From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [staging-next] Fix meson builds
Date: Sun, 23 Jan 2022 03:53:50 +0000
Message-ID: <156192.rc790217536@nixpkgs.nixlore.dev>
In-Reply-To: <156192.patch.d251bc57bc98@nixpkgs.nixlore.dev>
References: <156192@nixpkgs.nixlore.dev> <156192.patch.d251bc57bc98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156192#discussion_r790217536
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/scrcpy/default.nix b/pkgs/misc/scrcpy/default.nix
> @@ -47,7 +47,6 @@ stdenv.mkDerivation rec {
>      echo -n > server/meson.build
>    '';
>  
> -  mesonFlags = [ "-Doverride_server_path=${prebuilt_server}" ];

The option name seems to have always been different: https://github.com/Genymobile/scrcpy/blob/479abc8c7723d2d05b7c5027528acd91946a328c/meson_options.txt#L4
Maybe the symlink is not even necessary.
