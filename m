From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] looking-glass-client/kvmfr: B5.0.1 -> B6
Date: Mon, 23 Jan 2023 23:01:22 +0000
Message-ID: <207033.rc1084657387@nixpkgs.nixlore.dev>
In-Reply-To: <207033.patch.9fa5c1f0a85f@nixpkgs.nixlore.dev>
References: <207033@nixpkgs.nixlore.dev> <207033.patch.9fa5c1f0a85f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207033#discussion_r1084657387
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
> @@ -16,40 +48,32 @@ let
> [...]
> +    [ libGL libX11 freefont_ttf spice-protocol expat libbfd nettle fontconfig libffi ]
> +    ++ lib.optionals xorgSupport [ libxkbcommon libXi libXScrnSaver libXinerama libXcursor libXpresent libXext libXrandr ]
> +    ++ lib.optionals waylandSupport [ libxkbcommon wayland wayland-protocols ]
> +    ++ lib.optionals pipewireSupport [ pipewire libsamplerate ]
> +    ++ lib.optionals pulseSupport [ pulseaudio libsamplerate ];
> +
> +  cmakeFlags =
> +    [ "-DOPTIMIZE_FOR_NATIVE=OFF" ]

```suggestion
  buildInputs = [ libGL libX11 freefont_ttf spice-protocol expat libbfd nettle fontconfig libffi ]
    ++ lib.optionals xorgSupport [ libxkbcommon libXi libXScrnSaver libXinerama libXcursor libXpresent libXext libXrandr ]
    ++ lib.optionals waylandSupport [ libxkbcommon wayland wayland-protocols ]
    ++ lib.optionals pipewireSupport [ pipewire libsamplerate ]
    ++ lib.optionals pulseSupport [ pulseaudio libsamplerate ];

  cmakeFlags = [ "-DOPTIMIZE_FOR_NATIVE=OFF" ]
```
nit
