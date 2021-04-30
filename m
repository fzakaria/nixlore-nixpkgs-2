From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: Don't fail to build when d3d isn't built
Date: Fri, 30 Apr 2021 01:48:35 +0000
Message-ID: <121139.rc623531792@nixpkgs.nixlore.dev>
In-Reply-To: <121139.patch.e22d1d37cc4b@nixpkgs.nixlore.dev>
References: <121139@nixpkgs.nixlore.dev> <121139.patch.e22d1d37cc4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121139#discussion_r623531792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -185,14 +185,14 @@ self = stdenv.mkDerivation {
>    postFixup = optionalString stdenv.isLinux ''
>      # set the default search path for DRI drivers; used e.g. by X server
>      substituteInPlace "$dev/lib/pkgconfig/dri.pc" --replace "$drivers" "${libglvnd.driverLink}"
> -    substituteInPlace "$dev/lib/pkgconfig/d3d.pc" --replace "$drivers" "${libglvnd.driverLink}"
> +    [ -f "$dev/lib/pkgconfig/d3d.pc" ] && substituteInPlace "$dev/lib/pkgconfig/d3d.pc" --replace "$drivers" "${libglvnd.driverLink}"
>  
>      # remove pkgconfig files for GL/EGL; they are provided by libGL.
>      rm -f $dev/lib/pkgconfig/{gl,egl}.pc

```suggestion
    rm $dev/lib/pkgconfig/{gl,egl}.pc
```

we want to notice when the files are missing
