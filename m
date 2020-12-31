From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chiaki: 1.3.0 -> 2.0.1 & touchpad support
Date: Thu, 31 Dec 2020 23:01:57 +0000
Message-ID: <107983.rc550703365@nixpkgs.nixlore.dev>
In-Reply-To: <107983.patch.b5a0c7466c28@nixpkgs.nixlore.dev>
References: <107983@nixpkgs.nixlore.dev> <107983.patch.b5a0c7466c28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107983#discussion_r550703365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/chiaki/default.nix b/pkgs/games/chiaki/default.nix
> @@ -1,23 +1,25 @@
> [...]
>    nativeBuildInputs = [
> -    cmake pkgconfig protobuf python3Packages.python python3Packages.protobuf
> +    cmake pkg-config protobuf python3Packages.python python3Packages.protobuf
>    ];
> -  buildInputs = [ ffmpeg libopus qtbase qtmultimedia qtsvg protobuf SDL2 ];
> +  buildInputs = [ ffmpeg libopus qtbase qtmultimedia qtsvg protobuf SDL2 ]
> +                ++ optionals stdenv.hostPlatform.isLinux [ libevdev udev]
> +                ++ optionals (stdenv.isDarwin) [ qtmacextras ];

```suggestion
    ++ optionals stdenv.hostPlatform.isLinux [ libevdev udev]
    ++ optionals (stdenv.isDarwin) [ qtmacextras ];
```
