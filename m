From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clutter: add darwin support
Date: Fri, 21 Oct 2022 23:07:00 +0000
Message-ID: <196849.rc1002248474@nixpkgs.nixlore.dev>
In-Reply-To: <196849.patch.bc0889b9e287@nixpkgs.nixlore.dev>
References: <196849@nixpkgs.nixlore.dev> <196849.patch.bc0889b9e287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196849#discussion_r1002248474
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cogl/default.nix b/pkgs/development/libraries/cogl/default.nix
> @@ -35,26 +36,32 @@ stdenv.mkDerivation rec {
> [...]
> +  ] ++ lib.optionals (!stdenv.isDarwin) [
>      "--enable-kms-egl-platform"
>      "--enable-wayland-egl-platform"
>      "--enable-wayland-egl-server"
>    ] ++ lib.optional gstreamerSupport "--enable-cogl-gst"
> -  ++ lib.optionals (!stdenv.isDarwin) [ "--enable-gles1" "--enable-gles2" ];
> +  ++ lib.optionals (!stdenv.isDarwin) [ "--enable-gles1" "--enable-gles2" ]
> +  ++ lib.optionals stdenv.isDarwin [ "--disable-glx" "--without-x" ];

Similarly for new flags. It will make bisecting easier if case new flags are added in the future.
