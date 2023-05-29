From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mesa: 23.0.3 -> 23.1.1
Date: Mon, 29 May 2023 11:13:44 +0000
Message-ID: <233220.rc1209207545@nixpkgs.nixlore.dev>
In-Reply-To: <233220.patch.bc9c66ef80f7@nixpkgs.nixlore.dev>
References: <233220@nixpkgs.nixlore.dev> <233220.patch.bc9c66ef80f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233220#discussion_r1209207545
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -219,10 +219,9 @@ self = stdenv.mkDerivation {
>      libX11 libXext libxcb libXt libXfixes libxshmfence libXrandr
>      libffi libvdpau libelf libXvMC
>      libpthreadstubs openssl /*or another sha1 provider*/
> -    zstd
> +    zstd libunwind
>    ] ++ lib.optionals haveWayland [ wayland wayland-protocols ]
> -    ++ lib.optionals stdenv.isLinux [ libomxil-bellagio libva-minimal udev ]
> -    ++ lib.optionals stdenv.isDarwin [ libunwind ]

libunwind was darwin-only and you made it unconditional.  Was that intentional/required?
