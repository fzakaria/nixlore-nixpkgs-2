From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudatoolkit: expose compute-sanitizer, nsys utilities
Date: Tue, 15 Mar 2022 01:22:22 +0000
Message-ID: <153542.rc826502421@nixpkgs.nixlore.dev>
In-Reply-To: <153542.patch.fbbc67ab2413@nixpkgs.nixlore.dev>
References: <153542@nixpkgs.nixlore.dev> <153542.patch.fbbc67ab2413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153542#discussion_r826502421
X-GitHub-Login: samuela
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

same nit re using `+ lib.optionalString`
