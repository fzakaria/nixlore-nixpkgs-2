From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2: build kmsdrm video driver on Linux
Date: Sat, 09 Apr 2022 12:12:33 +0000
Message-ID: <166556.rc846624390@nixpkgs.nixlore.dev>
In-Reply-To: <166556.rc846620347@nixpkgs.nixlore.dev>
References: <166556@nixpkgs.nixlore.dev> <166556.rc846620347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166556#discussion_r846624390
X-GitHub-Login: vcunat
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

560744/1024 = 547.6 and `du` added some rounding (allocation overhead).
```
$ nix path-info -S ./result
/nix/store/pyksj4gj6bjdsgfq3slfl28pa00h92vl-SDL2-2.0.20   545081840  = 519.8 MiB
```
