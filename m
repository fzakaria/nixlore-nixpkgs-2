From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: 1.15.1 -> 1.16.3
Date: Sat, 03 Feb 2024 02:35:00 +0000
Message-ID: <258392.rc1476923227@nixpkgs.nixlore.dev>
In-Reply-To: <258392.rc1467923087@nixpkgs.nixlore.dev>
References: <258392@nixpkgs.nixlore.dev> <258392.rc1467923087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258392#discussion_r1476923227
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -30,11 +30,17 @@ let
> [...]
> +    patches = eigen.patches or [] ++ [
> +      # Patch for Eigen seems to be necessary to avoid build errors as referenced here:
> +      # https://aur.archlinux.org/pkgbase/python-onnxruntime?O=30#comment-856116
> +      (fetchpatch {
> +        url = "https://gitlab.com/libeigen/eigen/-/commit/d0e3791b1a0e2db9edd5f1d1befdb2ac5a40efe0.patch";
> +        sha256 = "sha256-8qiNpuYehnoiGiqy0c3Mcb45pwrmc6W4rzCxoLDSvj0=";
> +      })
> +    ];

> Date: Wed, 20 Oct 2021 16:03:12 -0700
> Subject: [PATCH] Fix vectorized reductions for Eigen::half

Also how come this hasn't been merged upstream?
