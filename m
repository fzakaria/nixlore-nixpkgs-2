From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dm-tree: refactor to build from sources
Date: Fri, 31 Dec 2021 19:36:52 +0000
Message-ID: <152971.rc777048876@nixpkgs.nixlore.dev>
In-Reply-To: <152971.patch.d507c399d1e8@nixpkgs.nixlore.dev>
References: <152971@nixpkgs.nixlore.dev> <152971.patch.d507c399d1e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152971#discussion_r777048876
X-GitHub-Login: jonringer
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

Use of vendored source is an anti-pattern. Would be nice if upstream supported `find_package`
