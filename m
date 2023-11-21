From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiledb: 2.3.3 -> 2.14.1
Date: Tue, 21 Nov 2023 03:21:54 +0000
Message-ID: <219922.rc1399982693@nixpkgs.nixlore.dev>
In-Reply-To: <219922.rc1220217129@nixpkgs.nixlore.dev>
References: <219922@nixpkgs.nixlore.dev> <219922.rc1220217129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219922#discussion_r1399982693
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tiledb/default.nix b/pkgs/development/libraries/tiledb/default.nix
> @@ -11,6 +11,7 @@
>  , openssl
>  , boost
>  , libpqxx
> +, git

Otherwise the build fails like this:

```
-- Adding Magic as an external project
CMake Error at /nix/store/vnhl4zdy7igx9gd3q1d548vwzz15a9ma-cmake-3.27.7/share/cmake-3.27/Modules/ExternalProject.cmake:2851 (message):
  error: could not find git for clone of ep_magic
Call Stack (most recent call first):
  /nix/store/vnhl4zdy7igx9gd3q1d548vwzz15a9ma-cmake-3.27.7/share/cmake-3.27/Modules/ExternalProject.cmake:4345 (_ep_add_download_command)
  cmake/Modules/FindMagic_EP.cmake:90 (ExternalProject_Add)
  cmake/TileDB-Superbuild.cmake:92 (include)
  CMakeLists.txt:190 (include)
```
