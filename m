From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbase: use more than one core to build `qmake`
Date: Tue, 12 Apr 2022 12:28:43 +0000
Message-ID: <168086.rc848377487@nixpkgs.nixlore.dev>
In-Reply-To: <168086.patch.8660a09197d6@nixpkgs.nixlore.dev>
References: <168086@nixpkgs.nixlore.dev> <168086.patch.8660a09197d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168086#discussion_r848377487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -151,6 +151,9 @@ stdenv.mkDerivation {
>      ''}
>  
>      NIX_CFLAGS_COMPILE+=" -DNIXPKGS_QT_PLUGIN_PREFIX=\"$qtPluginPrefix\""
> +
> +    # paralellize compilation of qtmake, which happens within ./configure
> +    export MAKEFLAGS="-j$NIX_BUILD_CORES"

```suggestion
    export MAKEFLAGS+=" -j$NIX_BUILD_CORES"
```
Just noticed that appending is probably safer.
