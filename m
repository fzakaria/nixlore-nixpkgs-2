From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/21]_rocm-related:_5.4.0_=E2=86=92_5.4.1_&_various?= =?utf-8?q?_fixes/changes?=
Date: Fri, 16 Dec 2022 20:14:29 +0000
Message-ID: <206421.rc1051123043@nixpkgs.nixlore.dev>
In-Reply-To: <206421.rc1051079867@nixpkgs.nixlore.dev>
References: <206421@nixpkgs.nixlore.dev> <206421.rc1051079867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206421#discussion_r1051123043
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hip/default.nix b/pkgs/development/compilers/hip/default.nix
> @@ -116,105 +65,124 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    "-DHIP_COMMON_DIR=${hip}"
> -    "-DROCCLR_PATH=${rocclr}"
> -    "-DHIP_VERSION_BUILD_ID=0"
> +    "-DROCM_PATH=${rocminfo}"
> +    "-DHIP_PLATFORM=${hipPlatform}"
> +    "-DHIP_OFFICIAL_BUILD=ON"
> +    "-DHIP_COMMON_DIR=/build/source/hip-common"
> +    "-DHIPCC_BIN_DIR=/build/source/hipcc/build"

`src.name` has nothing to do with the absolute directory that will be dropped into during a build -- it can be anything, including not in `/build` when outside of a sandbox. Prefer `$PWD`, or relative paths when possible.
