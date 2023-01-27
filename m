From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_efficient-compression-tool:_0.9.1_=E2=86=92_0.9?= =?utf-8?q?.4?=
Date: Fri, 27 Jan 2023 03:02:24 +0000
Message-ID: <212833.rc1088546941@nixpkgs.nixlore.dev>
In-Reply-To: <212833.patch.570548e3fb29@nixpkgs.nixlore.dev>
References: <212833@nixpkgs.nixlore.dev> <212833.patch.570548e3fb29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212833#discussion_r1088546941
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/efficient-compression-tool/use-nixpkgs-libpng.patch b/pkgs/tools/compression/efficient-compression-tool/use-nixpkgs-libpng.patch
> @@ -37,28 +37,29 @@ index cc24367..7aa9f0a 100755
> [...]
>   
>   #make sure that we are using custom zlib and custom libpng options
>  -set(PNG_BUILD_ZLIB ON CACHE BOOL "use custom zlib within libpng" FORCE)
>   set(ZLIB_INCLUDE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/../zlib/ CACHE FILEPATH "custom zlib directory" FORCE)
>   if(NOT WIN32)
>   	add_compile_options(-Wno-macro-redefined)
> +@@ -28,9 +27,8 @@ if(NOT MSVC)
> + 	set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -Wno-null-pointer-subtraction")

Can this be defined in default.nix?
