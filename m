From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Tue, 18 Jul 2023 02:10:56 +0000
Message-ID: <235024.rc1266099008@nixpkgs.nixlore.dev>
In-Reply-To: <235024.rc1266073049@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.rc1266073049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1266099008
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dcgm/default.nix b/pkgs/os-specific/linux/dcgm/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +  # Add our paths to the CUDA paths so FindCuda.cmake can find them.
> +  EXTRA_CUDA_PATHS = lib.strings.concatMapStringsSep "\n" mkAppendCudaPaths cudaToolkits;
> +  prePatch = ''
> +    echo "$EXTRA_CUDA_PATHS"$'\n'"$(cat cmake/FindCuda.cmake)" > cmake/FindCuda.cmake
> +  '';
> +
> +  hardeningDisable = [ "all" ];

I tried disabling only some hardenings with no success. I did not see a pattern in Nixpkgs of documenting the exact failures that exist with each hardening mode. That would be a significant amount of work and it would likely bitrot very quickly.
