From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: check if NIX_CC exists before using it
Date: Tue, 01 Nov 2022 18:19:53 +0000
Message-ID: <192943.rc1010757790@nixpkgs.nixlore.dev>
In-Reply-To: <192943.rc1010752166@nixpkgs.nixlore.dev>
References: <192943@nixpkgs.nixlore.dev> <192943.rc1010752166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192943#discussion_r1010757790
X-GitHub-Login: KiruyaMomochi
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

It may cause error before https://github.com/NixOS/nixpkgs/pull/192943/commits/7a9d47dea69555e7e3e7fd45895bd4f35be8e53d, but I think now it's fine!
