From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix clangd wrapper
Date: Sat, 24 Apr 2021 01:11:31 +0000
Message-ID: <120229.rc619559095@nixpkgs.nixlore.dev>
In-Reply-To: <120229.patch.782cb7aea0e6@nixpkgs.nixlore.dev>
References: <120229@nixpkgs.nixlore.dev> <120229.patch.782cb7aea0e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120229#discussion_r619559095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clang-tools/wrapper b/pkgs/development/tools/clang-tools/wrapper
> @@ -1,20 +1,27 @@
> [...]
> -export CPATH=${CPATH}${CPATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE})
> -export CPATH=${CPATH}${CPATH:+':'}@libc_includes@
> -export CPLUS_INCLUDE_PATH=${CPATH}${CPATH:+':'}@libcpp_includes@
> +export CPATH=${CPATH}${CPATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE} \
> +					       $(<@clang@/nix-support/libc-cflags))
> +export CPLUS_INCLUDE_PATH=${CPLUS_INCLUDE_PATH}${CPLUS_INCLUDE_PATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE} \
> +										      $(<@clang@/nix-support/libcxx-cxxflags) \
> +										      $(<@clang@/nix-support/libc-cflags))

Please don't mix tabs and spaces.
