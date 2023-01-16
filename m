From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Mon, 16 Jan 2023 13:04:15 +0000
Message-ID: <206995.rc1071220373@nixpkgs.nixlore.dev>
In-Reply-To: <206995.rc1071199480@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.rc1071199480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1071220373
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hipfft/default.nix b/pkgs/development/libraries/hipfft/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  cmakeFlags = [
> +    "-DCMAKE_C_COMPILER=hipcc"
> +    "-DCMAKE_CXX_COMPILER=hipcc"
> +    "-DCMAKE_MODULE_PATH=${hip}/lib/cmake/hip"
> +    "-DHIP_ROOT_DIR=${hip}"
> +    "-DHIP_PATH=${hip}"
> +    # Manually define CMAKE_INSTALL_<DIR>
> +    # See: https://github.com/NixOS/nixpkgs/pull/197838

This is something that should be fixed upstream, in likely ``rocm-cmake``.
For now, there is no real reason to change this and said pull request explains the reasoning behind this.
See the current issue: https://github.com/RadeonOpenCompute/rocm-cmake/issues/121
