From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Fixing Libiio build
Date: Sun, 30 May 2021 23:16:15 +0000
Message-ID: <124951.rc642141834@nixpkgs.nixlore.dev>
In-Reply-To: <124951@nixpkgs.nixlore.dev>
References: <124951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124951#discussion_r642141834
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiio/cmake-fix-libxml2-find-package.patch b/pkgs/development/libraries/libiio/cmake-fix-libxml2-find-package.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/CMakeLists.txt	2021-05-30 13:46:22.256040282 +0200
> ++++ b/CMakeLists.txt	2021-05-30 14:15:42.530181216 +0200
> +@@ -333,7 +333,7 @@
> + # So, try first to find the CMake module provided by libxml2 package, then fallback
> + # on the CMake's FindLibXml2.cmake module (which can lack some definition, especially
> + # in static build case).
> +-find_package(LibXml2 QUIET NO_MODULE)
> ++find_package(LibXml2 QUIET MODULE)

Would that not be an issue with libxml2 itself?

I do see the config present at /nix/store/7xd3qxnfqd9gy2wxd5i4q2v4r9201imm-libxml2-2.9.12-dev/lib/cmake/libxml2/libxml2-config.cmake
