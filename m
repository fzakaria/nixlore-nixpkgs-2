From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: refactor source fetching
Date: Tue, 02 Nov 2021 17:34:31 +0000
Message-ID: <144051.rc741322797@nixpkgs.nixlore.dev>
In-Reply-To: <144051.patch.d96ab39a64fc@nixpkgs.nixlore.dev>
References: <144051@nixpkgs.nixlore.dev> <144051.patch.d96ab39a64fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144051#discussion_r741322797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -31,22 +31,23 @@ in stdenv.mkDerivation rec {
> [...]
> -  ARROW_MIMALLOC_URL = fetchurl {
> -    # From
> -    # ./cpp/cmake_modules/ThirdpartyToolchain.cmake
> -    # ./cpp/thirdparty/versions.txt
> -    url =
> -      "https://github.com/microsoft/mimalloc/archive/v1.7.2.tar.gz";
> -    hash = "sha256-sZEuNUVlpLaYQQ91g8D4OTSm27Ot5Uq33csVaTIJNr0=";
> +  ARROW_XSIMD_URL = fetchFromGitHub {

Does this gold a path to the nix store or the content itself?
