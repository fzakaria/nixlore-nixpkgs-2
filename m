From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Packaged extra JAX libs
Date: Fri, 31 Dec 2021 16:15:25 +0000
Message-ID: <152754.rc777029364@nixpkgs.nixlore.dev>
In-Reply-To: <152754.rc776888240@nixpkgs.nixlore.dev>
References: <152754@nixpkgs.nixlore.dev> <152754.rc776888240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152754#discussion_r777029364
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-tree/cmake.patch b/pkgs/development/python-modules/dm-tree/cmake.patch
> @@ -0,0 +1,70 @@
> [...]
> +-                   -DLIBRARY_OUTPUT_PATH=${CMAKE_SOURCE_DIR}/abseil-cpp/lib
> +-)
> +-ExternalProject_Get_Property(abseil-cpp install_dir)
> +-set(abseil_install_dir ${install_dir})
> +-include_directories (${abseil_install_dir}/include)
> +-
> ++find_package(absl REQUIRED)
> +

Ack, will see if I can upstream it separately, will keep the patch meanwhile.
