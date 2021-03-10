From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sage dependency updates
Date: Wed, 10 Mar 2021 20:39:59 +0000
Message-ID: <114881.rc591855106@nixpkgs.nixlore.dev>
In-Reply-To: <114881.rc589040987@nixpkgs.nixlore.dev>
References: <114881@nixpkgs.nixlore.dev> <114881.rc589040987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114881#discussion_r591855106
X-GitHub-Login: symphorien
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

My point is not on the technical merits of adding or removing `null`, just that this PR has enough meat that such debatable nitpicking might be detrimental. But I guess my comment was counterproductive, so let's cut it short: do as you wish.
