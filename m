From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudatoolkit: expose compute-sanitizer, nsys utilities
Date: Tue, 15 Mar 2022 03:11:01 +0000
Message-ID: <153542.rc826543605@nixpkgs.nixlore.dev>
In-Reply-To: <153542.rc826502421@nixpkgs.nixlore.dev>
References: <153542@nixpkgs.nixlore.dev> <153542.rc826502421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153542#discussion_r826543605
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -208,6 +220,11 @@ stdenv.mkDerivation rec {
>    # --force-rpath prevents changing RPATH (set above) to RUNPATH.
>    postFixup = ''
>      addOpenGLRunpath --force-rpath {$out,$lib}/lib/lib*.so
> +    ${lib.optionalString (lib.versionAtLeast version "11") ''
> +      addOpenGLRunpath $out/cuda_sanitizer_api/compute-sanitizer/*
> +      addOpenGLRunpath $out/cuda_sanitizer_api/compute-sanitizer/x86/*
> +      addOpenGLRunpath $out/target-linux-x64/*
> +    ''}

Fixed in cbc2d73
