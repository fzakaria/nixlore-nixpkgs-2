From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Packaged extra JAX libs
Date: Thu, 30 Dec 2021 23:10:09 +0000
Message-ID: <152754.rc776888240@nixpkgs.nixlore.dev>
In-Reply-To: <152754.patch.5e3cbff2e071@nixpkgs.nixlore.dev>
References: <152754@nixpkgs.nixlore.dev> <152754.patch.5e3cbff2e071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152754#discussion_r776888240
X-GitHub-Login: jonringer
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

this doesn't have to be a blocker for this PR, but it might be nice to upstream the package with a `find_package ... fallback to external` type of workflow.
