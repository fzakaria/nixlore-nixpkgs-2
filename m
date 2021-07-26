From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer: 2.3.56.5 -> 2.3.56.8
Date: Mon, 26 Jul 2021 19:25:27 +0000
Message-ID: <130028.rc676881830@nixpkgs.nixlore.dev>
In-Reply-To: <130028.patch.c879a416bbcf@nixpkgs.nixlore.dev>
References: <130028@nixpkgs.nixlore.dev> <130028.patch.c879a416bbcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130028#discussion_r676881830
X-GitHub-Login: symphorien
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

building without optimizations is still problematic. you should still have reasonable backtraces with separateDebugInfo even with a release build.
