From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: 1.15.1 -> 1.16.3
Date: Wed, 07 Feb 2024 08:49:19 +0000
Message-ID: <258392.rc1481105999@nixpkgs.nixlore.dev>
In-Reply-To: <258392.rc1469582973@nixpkgs.nixlore.dev>
References: <258392@nixpkgs.nixlore.dev> <258392.rc1469582973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258392#discussion_r1481105999
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -30,11 +30,17 @@ let
> [...]
> -    rev = "d10b27fe37736d2944630ecd7557cefa95cf87c9";
> -    sha256 = "sha256-Lmco0s9gIm9sIw7lCr5Iewye3RmrHEE4HLfyzRkQCm0=";
> +  eigen' = applyPatches {
> +    name = "patch-build-error.patch";
> +    src = eigen.src;
> +    patches = eigen.patches or [] ++ [
> +      # Patch for Eigen seems to be necessary to avoid build errors as referenced here:
> +      # https://aur.archlinux.org/pkgbase/python-onnxruntime?O=30#comment-856116

I think because python-onnxruntime was moved out of AUR into extra. Unfortunately the comments are now gone it seems :'(

Internet archive to the rescue: https://web.archive.org/web/20240121014111/https://aur.archlinux.org/pkgbase/python-onnxruntime?O=40#comment-856116

> I find that this package fails to build with errors like this unless eigen is patched with [this commit](https://gitlab.com/libeigen/eigen/-/commit/d0e3791b1a0e2db9edd5f1d1befdb2ac5a40efe0)
