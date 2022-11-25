From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Fri, 25 Nov 2022 09:04:54 +0000
Message-ID: <202015.rc1032146837@nixpkgs.nixlore.dev>
In-Reply-To: <202015.patch.8091739d36c7@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.patch.8091739d36c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1032146837
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
> @@ -17,12 +17,21 @@
> [...]
>  qtModule {
>    pname = "qtmultimedia";
>    qtInputs = [ qtbase qtdeclarative qtsvg qtshadertools ];
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ libpulseaudio elfutils libunwind alsa-lib wayland orc ];
> -  propagatedBuildInputs = [ gstreamer gst-plugins-base gst-plugins-good gst-libav gst-vaapi ];
> +  buildInputs = [ libunwind orc ]
> +    ++ lib.optionals (!stdenv.isDarwin) [ libpulseaudio elfutils alsa-lib wayland ];

```suggestion
    ++ lib.optionals (stdenv.isLinux) [ libpulseaudio elfutils alsa-lib wayland ];
```
