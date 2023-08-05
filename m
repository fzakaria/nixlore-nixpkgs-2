From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add GlamorousToolkit package
Date: Sat, 05 Aug 2023 11:33:08 +0000
Message-ID: <240139.rc1285027839@nixpkgs.nixlore.dev>
In-Reply-To: <240139.patch.f64231965061@nixpkgs.nixlore.dev>
References: <240139@nixpkgs.nixlore.dev> <240139.patch.f64231965061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240139#discussion_r1285027839
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glamoroustoolkit/default.nix b/pkgs/development/tools/glamoroustoolkit/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +      dbus
> +      libXcursor
> +      libXrandr
> +      libXi
> +      stdenv.cc.cc.lib
> +    ];
> +
> +  preFixup = ''

```suggestion
preFixup = let
    libPath = lib.makeLibraryPath [
      cairo
      dbus
      fontconfig
      freetype
      glib
      gtk3
      libX11
      libXcursor
      libXext
      libXi
      libXrandr
      libXrender
      libglvnd
      libuuid
      libxcb
      stdenv.cc.cc.lib
    ];
  in ''
```
