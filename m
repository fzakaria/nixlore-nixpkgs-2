From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-compute-runtime: 21.42.21270 -> 22.17.23034
Date: Thu, 05 May 2022 21:11:41 +0000
Message-ID: <171656.rc866317744@nixpkgs.nixlore.dev>
In-Reply-To: <171656.patch.4b227488a13f@nixpkgs.nixlore.dev>
References: <171656@nixpkgs.nixlore.dev> <171656.patch.4b227488a13f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171656#discussion_r866317744
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/intel-graphics-compiler/default.nix b/pkgs/development/compilers/intel-graphics-compiler/default.nix
> @@ -52,6 +54,21 @@ stdenv.mkDerivation rec {
> [...]
> +                      '${spirv-tools}' \
> +            --replace 'SPIRV-Headers_INCLUDE_DIR "/usr/include"' \
> +                      'SPIRV-Headers_INCLUDE_DIR "${spirv-headers}/include"' \
> +            --replace 'set_target_properties(SPIRV-Tools' \
> +                      'set_target_properties(SPIRV-Tools-shared' \
> +            --replace 'IGC_BUILD__PROJ__SPIRV-Tools SPIRV-Tools' \
> +                      'IGC_BUILD__PROJ__SPIRV-Tools SPIRV-Tools-shared'
> +          substituteInPlace ./IGC/AdaptorOCL/igc-opencl.pc.in \

Nitpick: Indentation is different from above.
