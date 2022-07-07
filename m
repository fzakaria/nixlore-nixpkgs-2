From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add derivation for ocs-url
Date: Thu, 07 Jul 2022 20:53:09 +0000
Message-ID: <180348.rc916272681@nixpkgs.nixlore.dev>
In-Reply-To: <180348.patch.1087880e0b8f@nixpkgs.nixlore.dev>
References: <180348@nixpkgs.nixlore.dev> <180348.patch.1087880e0b8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180348#discussion_r916272681
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ocs-url/default.nix b/pkgs/tools/misc/ocs-url/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  dontWrapQtApps = true;
> +
> +  buildInputs = with libsForQt5.qt5;
> +    [ qtbase qtsvg qtquickcontrols qmake ] ++ [ git ];
> +
> +  buildPhase = ''
> +    source $stdenv/setup
> +    runHook preBuild

I think you could make `buildPhase` a default if you moved things around:

1. Move to `postPatch` (or `postUnpack`) source fiddling:
```
    mkdir -p ./lib/qtil
    cp -r ../qtil/* lib/qtil/
```

2. Move to `configurePhase` (or `postConfigure`): `qmake PREFIX=$out`.

As a benefit you would get `make` ran with parallelism enabled by default.
