From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2: build kmsdrm video driver on Linux
Date: Sat, 09 Apr 2022 12:08:10 +0000
Message-ID: <166556.rc846623875@nixpkgs.nixlore.dev>
In-Reply-To: <166556.rc846620347@nixpkgs.nixlore.dev>
References: <166556@nixpkgs.nixlore.dev> <166556.rc846620347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166556#discussion_r846623875
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/SDL2/default.nix b/pkgs/development/libraries/SDL2/default.nix
> @@ -92,7 +95,8 @@ stdenv.mkDerivation rec {
>      ++ optional pulseaudioSupport libpulseaudio
>      ++ optional udevSupport udev
>      ++ optionals waylandSupport [ wayland wayland-protocols libxkbcommon ]
> -    ++ optionals x11Support [ libICE libXi libXScrnSaver libXcursor libXinerama libXext libXrandr libXxf86vm ];
> +    ++ optionals x11Support [ libICE libXi libXScrnSaver libXcursor libXinerama libXext libXrandr libXxf86vm ]
> +    ++ optionals drmSupport [ libdrm mesa ];

I wonder why you're getting 40M more than me then. I'm on x86_64-linux.
