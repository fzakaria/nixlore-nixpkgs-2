From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sage dependency updates
Date: Mon, 08 Mar 2021 11:17:35 +0000
Message-ID: <114881.rc589348040@nixpkgs.nixlore.dev>
In-Reply-To: <114881.rc589040987@nixpkgs.nixlore.dev>
References: <114881@nixpkgs.nixlore.dev> <114881.rc589040987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114881#discussion_r589348040
X-GitHub-Login: SuperSandro2000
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

> Your dislike of null is not universal

``? null`` for optional features it is not required and even discouraged because hides errors when renaming and removing packages and breaks overrides in certain cases. There are certain use cases where it is required but I am pretty sure in this case it will not cause any regressions and make sage easier to maintain.

> I was just following the existing package convention of not depending on packages that are only conditionally needed.

nixpkgs goes the other way most of the time and just includes most optional features by default.

> "xorg" might not be available on certain platforms

even if it is, it will never be null and marked broken or platforms will not allow it.

If an input package is null this is a bug and should be investigated.
