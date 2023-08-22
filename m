From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.autoAddOpenGLRunpathHook: don't skip shared libraries
Date: Tue, 22 Aug 2023 01:03:42 +0000
Message-ID: <250639.rc1300796218@nixpkgs.nixlore.dev>
In-Reply-To: <250639.patch.065f90d25c22@nixpkgs.nixlore.dev>
References: <250639@nixpkgs.nixlore.dev> <250639.patch.065f90d25c22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250639#discussion_r1300796218
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/auto-add-opengl-runpath-hook.sh b/pkgs/development/compilers/cudatoolkit/auto-add-opengl-runpath-hook.sh
> @@ -2,17 +2,21 @@
>  # Run addOpenGLRunpath on all dynamically linked, ELF files
>  echo "Sourcing auto-add-opengl-runpath-hook"
>  
> +elfHasDynamicSection() {
> +    patchelf --print-rpath "$1" >& /dev/null

This file uses 2-space tabs. But not worth a big rebuild just to fix that.
