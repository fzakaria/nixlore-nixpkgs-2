From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antlr4.runtime.cpp: install CMake config files
Date: Wed, 15 Jun 2022 10:18:12 +0000
Message-ID: <147355.c1156282127@nixpkgs.nixlore.dev>
In-Reply-To: <147355@nixpkgs.nixlore.dev>
References: <147355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147355#issuecomment-1156282127
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a minimal self-contained example using flakes:
```
$ cat flake.nix 
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in rec {
        defaultPackage = with pkgs;
          stdenv.mkDerivation rec {
            name = "antlr-example";
            nativeBuildInputs = [
              cmake
            ];
            buildInputs = [
              antlr.runtime.cpp
            ];
          };
      });
}


$ cat CMakeLists.txt 
cmake_minimum_required(VERSION 3.21)
project(antlr-example CXX)
find_package(antlr4-runtime NAMES antlr4 antlr4-runtime REQUIRED)


$ nix develop
$ cmake -B build .
-- The CXX compiler identification is GNU 11.3.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/61zfi5pmhb0d91422f186x26v7b52y5k-gcc-wrapper-11.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Configuring done
-- Generating done
-- Build files have been written to: /build
```

The one slightly tricky bit was passing multiple `NAMES` to `find_package` since CMake uses those names to locate the file:
```
/nix/store/r62mwh3yad1s8sa7r1icn7fhfdc06sss-antlr-runtime-cpp-4.8-dev/lib/cmake/antlr4/antlr4-runtime-config.cmake
```
and traditionally, the directory name and the name before `-config.cmake` are the same. The algorithm used by CMake is described in https://cmake.org/cmake/help/latest/command/find_package.html#config-mode-search-procedure
