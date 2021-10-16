From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sat, 16 Oct 2021 16:59:34 +0000
Message-ID: <141883.rc730287259@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.387e092eb5f0@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.387e092eb5f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r730287259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
> @@ -0,0 +1,24 @@
> [...]
> +  qtInputs = [ qtbase qtdeclarative ];
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ gstreamer gst-plugins-base libpulseaudio ]
> +    ++ lib.optional (stdenv.isLinux) alsa-lib
> +    ++ lib.optional (lib.versionAtLeast qtbase.version "5.14.0" && stdenv.isLinux) wayland;
> +  outputs = [ "bin" "dev" "out" ];
> +  qmakeFlags = [ "GST_VERSION=1.0" ];
> +  NIX_LDFLAGS = lib.optionalString (stdenv.isDarwin) "-lobjc";

```suggestion
  NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-lobjc";
```
