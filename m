From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Thu, 29 Jun 2023 15:25:56 +0000
Message-ID: <240433.rc1246787873@nixpkgs.nixlore.dev>
In-Reply-To: <240433.r1505558421@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.r1505558421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1246787873
X-GitHub-Login: tjni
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

Is there significance to doing the `find_package` call for ICU here versus below around line 397, where to me it feels more logical?
