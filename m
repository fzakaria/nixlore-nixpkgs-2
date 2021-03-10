From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sage dependency updates
Date: Wed, 10 Mar 2021 21:06:24 +0000
Message-ID: <114881.rc591871458@nixpkgs.nixlore.dev>
In-Reply-To: <114881.rc589040987@nixpkgs.nixlore.dev>
References: <114881@nixpkgs.nixlore.dev> <114881.rc589040987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114881#discussion_r591871458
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

@symphorien I appreciate you stepping in to make sure the PR wasn't derailed by the `null` point, thank you! I offered to do an extra rebase for the same reason, in fact.
