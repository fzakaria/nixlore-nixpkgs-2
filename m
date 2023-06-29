From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Thu, 29 Jun 2023 22:19:28 +0000
Message-ID: <240433.rc1247225083@nixpkgs.nixlore.dev>
In-Reply-To: <240433.rc1246787873@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.rc1246787873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1247225083
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/swift-corelibs/0004-Use-nixpkgs-icu.patch b/pkgs/os-specific/darwin/swift-corelibs/0004-Use-nixpkgs-icu.patch
> @@ -0,0 +1,157 @@
> [...]
> +                 # Stream
> +@@ -327,7 +331,8 @@
> + target_include_directories(CoreFoundation
> +                            PRIVATE
> +                              ${CMAKE_SOURCE_DIR})
> +-if(CMAKE_SYSTEM_NAME STREQUAL Linux OR CMAKE_SYSTEM_NAME STREQUAL Android)
> ++if(CMAKE_SYSTEM_NAME STREQUAL Darwin OR CMAKE_SYSTEM_NAME STREQUAL Linux OR CMAKE_SYSTEM_NAME STREQUAL Android)
> ++  find_package(ICU COMPONENTS uc i18n data REQUIRED)

No. It was opportunistically taking advantage of the Linux stuff to build on Darwin. I can rework to be more clearly set aside in a Darwin-specific section, so it’s clear that it’s a Darwin build configuration.
