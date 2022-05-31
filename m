From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Tue, 31 May 2022 17:27:05 +0000
Message-ID: <175335.rc885910215@nixpkgs.nixlore.dev>
In-Reply-To: <175335.rc885715335@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev> <175335.rc885715335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#discussion_r885910215
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/lokinet/default.nix b/pkgs/applications/networking/p2p/lokinet/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  githash = "440b547d2c3e7384ec82ec21f0b1635e42bcda64";
> +
> +  src = fetchFromGitHub {
> +    owner = "oxen-io";
> +    repo = "lokinet";
> +    rev = "v${version}";
> +    sha256 = "AaGsRg9S9Cng9emI/mN09QSOIRbE+x3916clWAwLnRs=";
> +    fetchSubmodules = true;

Tried to, but it results in a bunch of errors, not sure how to deal with it :
```
-- Checking for module 'libuv>=1.18.0'
--   Found libuv, version 1.44.1
-- Checking for module 'libsodium>=1.0.18'
--   Found libsodium, version 1.0.18
-- Checking for module 'liboxenc>=1.0.3'
--   No package 'liboxenc' found
-- using oxen-encoding submodule
CMake Error at CMakeLists.txt:194 (add_subdirectory):
  The source directory

    /build/source/external/oxen-encoding

  does not contain a CMakeLists.txt file.


CMake Error at CMakeLists.txt:195 (add_library):
  add_library cannot create ALIAS target "oxenc::oxenc" because target
  "oxenc" does not already exist.


-- Checking for module 'liboxenmq>=1.2.12'
--   No package 'liboxenmq' found
-- using oxenmq submodule
CMake Error at CMakeLists.txt:207 (add_subdirectory):
  The source directory

    /build/source/external/oxen-mq

  does not contain a CMakeLists.txt file.


-- Looking for pthread.h
-- Looking for pthread.h - found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE  
-- Checking for module 'libunbound'
--   Found libunbound, version 1.14.0
-- Checking for module 'libsystemd'
--   Found libsystemd, version 250
CMake Error at external/CMakeLists.txt:37 (add_subdirectory):
  The source directory

    /build/source/external/nlohmann

  does not contain a CMakeLists.txt file.


CMake Error at external/CMakeLists.txt:38 (add_subdirectory):
  The source directory

    /build/source/external/cxxopts

  does not contain a CMakeLists.txt file.


CMake Error at external/CMakeLists.txt:39 (add_subdirectory):
  The source directory

    /build/source/external/date

  does not contain a CMakeLists.txt file.


-- Checking for module 'sqlite3'
--   Found sqlite3, version 3.38.5
CMake Error at cmake/ngtcp2_lib.cmake:5 (file):
  file STRINGS file "/build/source/external/ngtcp2/CMakeLists.txt" cannot be
  read.
Call Stack (most recent call first):
  external/CMakeLists.txt:56 (add_ngtcp2_lib)
```
