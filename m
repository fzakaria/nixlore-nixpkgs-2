From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vpp: init at 23.06
Date: Fri, 22 Sep 2023 11:18:11 +0000
Message-ID: <256601.rc1334247403@nixpkgs.nixlore.dev>
In-Reply-To: <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
References: <256601@nixpkgs.nixlore.dev> <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256601#discussion_r1334247403
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/vpp/quicly/0001-cmake-install.patch b/pkgs/servers/vpp/quicly/0001-cmake-install.patch
> @@ -0,0 +1,30 @@
> [...]
> +index 5142bac..7b95f74 100644
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -33,6 +33,8 @@ ENDIF(NOT CMAKE_BUILD_TYPE)
> + SET(CMAKE_C_FLAGS "-std=c99 -Wall -g ${CC_WARNING_FLAGS} ${CMAKE_C_FLAGS}")
> + SET(CMAKE_C_FLAGS_DEBUG "-O0")
> + SET(CMAKE_C_FLAGS_RELEASE "-O2")
> ++SET(CMAKE_POSITION_INDEPENDENT_CODE ON)

1. It  should be upstreamed
2. Use [GNUInstallDirs](https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html)
