From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sage dependency updates
Date: Mon, 08 Mar 2021 13:45:07 +0000
Message-ID: <114881.rc589430317@nixpkgs.nixlore.dev>
In-Reply-To: <114881.rc589040987@nixpkgs.nixlore.dev>
References: <114881@nixpkgs.nixlore.dev> <114881.rc589040987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114881#discussion_r589430317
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

Fair enough. I don't have a horse in this race, so I will let the giac package maintainer decide if removing `? null` is a desirable change. (By the way, is there a treewide effort to remove `? null` in such cases? I ask because knowing of such an effort would make the decision trivial.)

@symphorien What do you think? I don't mind at all doing an extra rebase. @SuperSandro2000 already changed it in #115361, which I think is an overstepping, but I urge you to consider this merely on technical grounds.

My opinion (which I am **not** claiming matters) is that users should not need to download `fltk` or `xorg.libX11` if they want to use `giac` and not `giac-with-xcas`, and if removing `? null` does keep this property (and does not break Darwin) I don't really mind.
