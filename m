From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer: 2.3.56.5 -> 2.3.56.8
Date: Tue, 27 Jul 2021 10:41:48 +0000
Message-ID: <130028.rc677330319@nixpkgs.nixlore.dev>
In-Reply-To: <130028.rc676881830@nixpkgs.nixlore.dev>
References: <130028@nixpkgs.nixlore.dev> <130028.rc676881830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130028#discussion_r677330319
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
> @@ -10,17 +10,20 @@ let
> [...]
>      postInstall = null;
> +    dontStrip = true;
> +    separateDebugInfo = true;
>  
>      # See https://github.com/supermerill/SuperSlicer/issues/432
>      cmakeFlags = super.cmakeFlags ++ [
>        "-DSLIC3R_BUILD_TESTS=0"
> +      "-DCMAKE_BUILD_TYPE=Debug"

~~I've tried it, and there were no line info left.~~

I think I've tried it with stripping enabled though. Will try again.
