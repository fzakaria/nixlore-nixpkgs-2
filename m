From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sage dependency updates
Date: Sun, 07 Mar 2021 15:04:49 +0000
Message-ID: <114881.rc589042994@nixpkgs.nixlore.dev>
In-Reply-To: <114881.rc589040987@nixpkgs.nixlore.dev>
References: <114881@nixpkgs.nixlore.dev> <114881.rc589040987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114881#discussion_r589042994
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/giac/default.nix b/pkgs/applications/science/math/giac/default.nix
> @@ -1,34 +1,47 @@
> [...]
>  , readline, gettext, libpng, libao, gfortran, perl
> -, enableGUI ? false, libGL ? null, libGLU ? null, xorg ? null, fltk ? null
> +, enableGUI ? false, enableMicroPy ? false, python3 ? null
> +, libGL ? null, libGLU ? null, xorg ? null, fltk ? null
>  }:
>  
>  assert enableGUI -> libGLU != null && libGL != null && xorg != null && fltk != null;
> +assert enableMicroPy -> python3 != null;

I was just following the existing package convention of not depending on packages that are only conditionally needed. I can definitely see the argument that Python 3 is ubiquitous while "xorg" might not be available on certain platforms, though. I don't mind changing it, but I will let @symphorien decide on the Python 3 dependency since he's this package's maintainer.
