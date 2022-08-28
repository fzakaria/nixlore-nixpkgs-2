From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.screeninfo: fix on X11
Date: Sun, 28 Aug 2022 18:35:49 +0000
Message-ID: <188197.rc956765747@nixpkgs.nixlore.dev>
In-Reply-To: <188197.patch.cad61be25ef5@nixpkgs.nixlore.dev>
References: <188197@nixpkgs.nixlore.dev> <188197.patch.cad61be25ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188197#discussion_r956765747
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/screeninfo/default.nix b/pkgs/development/python-modules/screeninfo/default.nix
> @@ -31,6 +31,15 @@ buildPythonApplication rec {
> [...]
>  
> +  postPatch = ''
> +    substituteInPlace screeninfo/enumerators/xinerama.py \
> +      --replace 'load_library("X11")' 'ctypes.cdll.LoadLibrary("${libX11}/lib/libX11.so")' \
> +      --replace 'load_library("Xinerama")' 'ctypes.cdll.LoadLibrary("${libXinerama}/lib/libXinerama.so")'
> +    substituteInPlace screeninfo/enumerators/xrandr.py \
> +      --replace 'load_library("X11")' 'ctypes.cdll.LoadLibrary("${libX11}/lib/libX11.so")' \
> +      --replace 'load_library("Xrandr")' 'ctypes.cdll.LoadLibrary("${libXrandr}/lib/libXrandr.so")'

Those are instead of the buildInputs, right?
