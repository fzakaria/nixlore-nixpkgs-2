From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: check if NIX_CC exists before using it
Date: Tue, 01 Nov 2022 18:12:50 +0000
Message-ID: <192943.rc1010752166@nixpkgs.nixlore.dev>
In-Reply-To: <192943.patch.5245e7324b18@nixpkgs.nixlore.dev>
References: <192943@nixpkgs.nixlore.dev> <192943.patch.5245e7324b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192943#discussion_r1010752166
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/001-search-path.diff b/pkgs/development/tools/build-managers/cmake/001-search-path.diff
> @@ -22,14 +22,16 @@ index b9381c3d7d..5e944640b5 100644
> [...]
> ++if(DEFINED ENV{NIX_CC})
> ++  if(IS_DIRECTORY "$ENV{NIX_CC}"
> ++    AND EXISTS "$ENV{NIX_CC}/nix-support/orig-libc"
> ++    AND EXISTS "$ENV{NIX_CC}/nix-support/orig-libc-dev")
> ++    file(STRINGS "$ENV{NIX_CC}/nix-support/orig-libc" _nix_cmake_libc)
> ++    file(STRINGS "$ENV{NIX_CC}/nix-support/orig-libc-dev" _nix_cmake_libc_dev)
> ++  else()
> ++    set(_nix_cmake_libc @libc_lib@)

This else-clause now doesn't hit if `NIX_CC` is not set. I'm not an expert oon CMake, but is it not possible to put the `DEFINED` check in the same if-statement?
