From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cudatoolkit: switch to autoPatchelf
Date: Mon, 27 Jun 2022 20:28:16 +0000
Message-ID: <178440.rc907770631@nixpkgs.nixlore.dev>
In-Reply-To: <178440.patch.15848ffa429c@nixpkgs.nixlore.dev>
References: <178440@nixpkgs.nixlore.dev> <178440.patch.15848ffa429c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178440#discussion_r907770631
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -189,47 +262,16 @@ stdenv.mkDerivation rec {
> [...]
> -  postFixup = ''
> -    addOpenGLRunpath --force-rpath {$out,$lib}/lib/lib*.so
> -  '' + lib.optionalString (lib.versionAtLeast version "11") ''
> -    addOpenGLRunpath $out/cuda_sanitizer_api/compute-sanitizer/*
> -    addOpenGLRunpath $out/cuda_sanitizer_api/compute-sanitizer/x86/*
> -    addOpenGLRunpath $out/target-linux-x64/*
> -  '';
> +    in "";

What's going on here? Where is `rpath` being used?
