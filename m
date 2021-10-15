From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] mesa: include /run/opengl-driver/lib in gbm path
Date: Fri, 15 Oct 2021 22:01:58 +0000
Message-ID: <141768.rc730146537@nixpkgs.nixlore.dev>
In-Reply-To: <141768.patch.5dbd3048b386@nixpkgs.nixlore.dev>
References: <141768@nixpkgs.nixlore.dev> <141768.patch.5dbd3048b386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141768#discussion_r730146537
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -123,6 +123,9 @@ self = stdenv.mkDerivation {
>      "-Dgallium-nine=${boolToString enableGalliumNine}" # Direct3D in Wine
>      "-Dosmesa=${boolToString enableOSMesa}" # used by wine
>      "-Dmicrosoft-clc=disabled" # Only relevant on Windows (OpenCL 1.2 API on top of D3D12)
> +
> +    # To enable non-mesa gdm backends to be found (e.g. Nvidia)
> +    "-Dgbm-backends-path=/run/opengl-driver/lib:${placeholder "drivers"}/lib"

The current default is `${placeholder "out"}/lib/gbm`.

It's also printed during the build:
```
        GBM:             yes
        GBM backends path: /nix/store/fw97n77j73d155k4lih2sfhlyn7f09s4-mesa-21.2.3/lib/gbm
```

However, that path doesn't exist with the default configuration (at least on amd64). We could potentially drop it but unless someone has time to investigate it's probably best to keep it unchanged for now:
```suggestion
    "-Dgbm-backends-path=/run/opengl-driver/lib:${placeholder "out"}/lib/gbm"
```

I didn't have time to look at the Nvidia situation yet. Any chance we could use `/run/opengl-driver/lib/gbm`?
