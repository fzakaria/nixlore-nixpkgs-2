From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chiaki: 1.3.0 -> 2.0.1 & touchpad support
Date: Wed, 30 Dec 2020 20:20:09 +0000
Message-ID: <107983.rc550316445@nixpkgs.nixlore.dev>
In-Reply-To: <107983.rc550312599@nixpkgs.nixlore.dev>
References: <107983@nixpkgs.nixlore.dev> <107983.rc550312599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107983#discussion_r550316445
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/chiaki/default.nix b/pkgs/games/chiaki/default.nix
> @@ -1,23 +1,27 @@
> [...]
>  
>    nativeBuildInputs = [
>      cmake pkgconfig protobuf python3Packages.python python3Packages.protobuf
>    ];
> -  buildInputs = [ ffmpeg libopus qtbase qtmultimedia qtsvg protobuf SDL2 ];
> +  buildInputs = [ ffmpeg libopus qtbase qtmultimedia qtsvg protobuf SDL2 ]
> +                ++ optionals stdenv.hostPlatform.isLinux [ libevdev udev]
> +                ++ optional (stdenv.isDarwin) qtmacextras;

done.
