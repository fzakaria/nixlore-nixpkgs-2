From: "j-brn" <j-brn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] looking-glass-client/kvmfr: B5.0.1 -> B6
Date: Thu, 22 Dec 2022 08:15:54 +0000
Message-ID: <207033.rc1055195834@nixpkgs.nixlore.dev>
In-Reply-To: <207033.rc1055083748@nixpkgs.nixlore.dev>
References: <207033@nixpkgs.nixlore.dev> <207033.rc1055083748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207033#discussion_r1055195834
X-GitHub-Login: j-brn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
> @@ -16,40 +48,32 @@ let
> [...]
> +    ++ lib.optionals pulseSupport [ pulseaudio libsamplerate ];
> +
> +  cmakeFlags =
> +    [ "-DOPTIMIZE_FOR_NATIVE=OFF" ]
> +    ++ lib.optionals (!xorgSupport) [ "-DENABLE_X11=no" ]
> +    ++ lib.optionals (!waylandSupport) [ "-DENABLE_WAYLAND=no" ]
> +    ++ lib.optionals (!pulseSupport) [ "-DENABLE_PULSEAUDIO=no" ]
> +    ++ lib.optionals (!pipewireSupport) [ "-DENABLE_PIPEWIRE=no" ];

Good catch! Changed in 0a0a60db08f5ddd7202e5e02ef169f1c58ee31ea
