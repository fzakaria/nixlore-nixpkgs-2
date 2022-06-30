From: "ken-matsui" <ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poac: init at 0.4.1
Date: Thu, 30 Jun 2022 19:02:38 +0000
Message-ID: <178258.c1171572078@nixpkgs.nixlore.dev>
In-Reply-To: <178258@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258#issuecomment-1171572078
X-GitHub-Login: ken-matsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres

> And, in that sense, your code is not compiling on any of the instances of ofborg bot. You can click on details links to read the details.

Does the following message mean "your code is not compiling on any of the instances of ofborg bot"?
I believe my code is compiled on only `aarch64-darwin`, but is my understanding correct?
```
The following builds were skipped because they don't evaluate on aarch64-darwin: poac.passthru.tests
```
https://github.com/NixOS/nixpkgs/pull/178258/checks?check_run_id=7074433153

---

> That being said, can you verify if Cmake's `FetchContent` allows caching?

I found [`FETCHCONTENT_SOURCE_DIR_<uppercaseName>`](https://cmake.org/cmake/help/latest/module/FetchContent.html#variable:FETCHCONTENT_SOURCE_DIR_%3CuppercaseName%3E); it worked as expected.
```diff
+ let
+   ut = fetchFromGitHub {
+     owner = "boost-ext";
+     repo = "ut";
+     rev = "v1.1.9";
+     sha256 = "sha256-Kvsy2FrS+6PbBrFJNDpO614SsFRCGRe2/41bZKTHMHA=";
+   };
+ in
  stdenv.mkDerivation rec {
    pname = "poac";
    version = "0.3.7";
...
    cmakeFlags = [
      "-DCPM_USE_LOCAL_PACKAGES=ON"
+     "-DFETCHCONTENT_SOURCE_DIR_UT=${ut}"
    ];

    buildInputs = [
      ...
+     ut
    ];
...
```
Before:
```console
--   Adding Boost::ut
    [ 11%] Creating directories for 'ut-populate'
    [ 22%] Performing download step (git clone) for 'ut-populate'
    Cloning into 'ut-src'...
    fatal: unable to access 'https://github.com/boost-ext/ut/': Could not resolve host: github.com
    Cloning into 'ut-src'...
    fatal: unable to access 'https://github.com/boost-ext/ut/': Could not resolve host: github.com
    Cloning into 'ut-src'...
    fatal: unable to access 'https://github.com/boost-ext/ut/': Could not resolve host: github.com
    -- Had to git clone more than once:
              3 times.
    CMake Error at ut-subbuild/ut-populate-prefix/tmp/ut-populate-gitclone.cmake:31 (message):
      Failed to clone repository: 'https://github.com/boost-ext/ut'
```
After:
```console
--   Adding Boost::ut
--     Downloading CPM.cmake to /build/source/build/cmake/CPM_0.31.1.cmake
CMake Error at /nix/store/daikj4k2krbkldmnz5jvc1k2h5s0iys1-source/CMakeLists.txt:46 (CPMAddPackage):
  Unknown CMake command "CPMAddPackage".


-- Configuring incomplete, errors occurred!
```
However, the configuration with CPM used in Boost::ut might be broken, so I will investigate.
