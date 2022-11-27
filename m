From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocm-related: build documentation by default
Date: Sun, 27 Nov 2022 18:04:31 +0000
Message-ID: <203301.rc1032987249@nixpkgs.nixlore.dev>
In-Reply-To: <203301.patch.37c997f05a02@nixpkgs.nixlore.dev>
References: <203301@nixpkgs.nixlore.dev> <203301.patch.37c997f05a02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203301#discussion_r1032987249
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/miopen/default.nix b/pkgs/development/libraries/miopen/default.nix
> @@ -179,22 +172,14 @@ in stdenv.mkDerivation (finalAttrs: {
>  
>    postInstall = ''
>      rm $out/bin/install_precompiled_kernels.sh
> +    mv ../doc/html $out/share/doc/miopen-${if useOpenCL then "opencl" else "hip"}
> +    mv ../doc/pdf/miopen.pdf $out/share/doc/miopen-${if useOpenCL then "opencl" else "hip"}

Should they be moved to `$doc/`?
