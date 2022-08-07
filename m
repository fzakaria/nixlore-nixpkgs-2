From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgtpuzzles-mobile: init
Date: Sun, 07 Aug 2022 08:57:22 +0000
Message-ID: <185517.rc939632659@nixpkgs.nixlore.dev>
In-Reply-To: <185517.rc939632164@nixpkgs.nixlore.dev>
References: <185517@nixpkgs.nixlore.dev> <185517.rc939632164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185517#discussion_r939632659
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sgt-puzzles/enable-mobile-ui.patch b/pkgs/games/sgt-puzzles/enable-mobile-ui.patch
> @@ -0,0 +1,12 @@
> +diff --git a/CMakeLists.txt b/CMakeLists.txt
> +index 9e8d96f..3e333b1 100644
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -1,5 +1,7 @@
> + cmake_minimum_required(VERSION 3.5)
> + 
> ++add_compile_definitions(STYLUS_BASED)

I agree the patch is brittle.

I tried settings flags, but it didn't seem to have the desired effect of setting STYLUS_BASED in the C preprocessor.

In particular, I tried setting various combinations of `CFLAGS`/`CMAKE_C_FLAGS` to `STYLUS_BASED`, `-DSTYLUS_BASED`, `-DSTYLUS_BASED=1`, etc.
