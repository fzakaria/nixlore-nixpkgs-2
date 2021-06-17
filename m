From: "urlordjames" <urlordjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drogon: init at 1.6.0
Date: Thu, 17 Jun 2021 14:47:59 +0000
Message-ID: <127117.rc653638068@nixpkgs.nixlore.dev>
In-Reply-To: <127117.rc653166284@nixpkgs.nixlore.dev>
References: <127117@nixpkgs.nixlore.dev> <127117.rc653166284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127117#discussion_r653638068
X-GitHub-Login: urlordjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/drogon/no_unused_parameter.patch b/pkgs/development/libraries/drogon/no_unused_parameter.patch
> @@ -0,0 +1,12 @@
> [...]
> +index f4b3b25..200870e 100755
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -71,6 +71,7 @@ endif (BUILD_DROGON_SHARED)
> + 
> + if (CMAKE_CXX_COMPILER_ID MATCHES GNU)
> +     target_compile_options(${PROJECT_NAME} PRIVATE -Wall -Wextra -Werror)
> ++    set(CMAKE_CXX_FLAGS -Wno-unused-parameter)

I did some more experimenting and I discovered that this patch is not needed if you include `openssl`.  For now I'll just include it, but I'll see if I can get this fixed upstream so I can make including `openssl` override-able.
