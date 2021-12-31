From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dm-tree: refactor to build from sources
Date: Fri, 31 Dec 2021 22:00:41 +0000
Message-ID: <152971.rc777059515@nixpkgs.nixlore.dev>
In-Reply-To: <152971.rc777048876@nixpkgs.nixlore.dev>
References: <152971@nixpkgs.nixlore.dev> <152971.rc777048876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152971#discussion_r777059515
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-tree/cmake.patch b/pkgs/development/python-modules/dm-tree/cmake.patch
> @@ -0,0 +1,70 @@
> [...]
> + # Needed to disable Abseil tests.
> + set (BUILD_TESTING OFF)
> + 
> + # Include abseil-cpp.
> +-set(ABSEIL_VER 20210324.2)
> +-include(ExternalProject)
> +-ExternalProject_Add(abseil-cpp
> +-  GIT_REPOSITORY    https://github.com/abseil/abseil-cpp.git

Rebased to the most recent commit and changed the patch to hopefully be submittable to the upstream (= falling back to vendored deps if `find_package` fails), will try to open PR with them but keeping the patch here for now as I want to decouple upstream PR from this one.
