From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Tue, 18 Jul 2023 02:26:42 +0000
Message-ID: <235024.rc1266106065@nixpkgs.nixlore.dev>
In-Reply-To: <235024.rc1266071671@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.rc1266071671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1266106065
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dcgm/default.nix b/pkgs/os-specific/linux/dcgm/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +  ];
> +
> +  # Builds CMake code to add CUDA paths for include and lib.
> +  mkAppendCudaPaths = { version, toolkit }: ''
> +    list(APPEND Cuda${version}_INCLUDE_PATHS "${toolkit}/include")
> +    list(APPEND Cuda${version}_LIB_PATHS "${toolkit}/lib" "${toolkit.lib}/lib")
> +  '';
> +in gcc11Stdenv.mkDerivation rec {

gcc11 is specifically [used by upstream](https://github.com/NVIDIA/DCGM/blob/7e1012302679e4bb7496483b32dcffb56e528c92/dcgmbuild/build.sh#L22) and I couldn't get it to build with vanilla `gcc`. Like I said, DCGM is *very* particular about its build setup. I was rather surprised I could get it working in Nix at all... 😅
