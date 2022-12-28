From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minizip2 -> minizip-ng: 2.10.6 -> 3.0.7
Date: Wed, 28 Dec 2022 11:40:15 +0000
Message-ID: <205689.c1366588238@nixpkgs.nixlore.dev>
In-Reply-To: <205689@nixpkgs.nixlore.dev>
References: <205689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205689#issuecomment-1366588238
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few minor improvements:
* Use an upstream commit which sets the default `MZ_SIGNING=OFF` instead of a manual override
* Make `BUILD_SHARED_LIBS` setting dependent on `stdenv.hostPlatform.isStatic`
* Move `MZ_LIBCOMP=OFF` to a conditional list dependent on `stdenv.hostPlatform.isDarwin`
* Switch tests ON/OFF depending on `doCheck`

I am not fully sure my understanding regarding `pkgsStatic` and `pkgsCross` is correct, but these observations may be related:
* `doCheck` is true only if the host platform [can be executed](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L162) on the build platform
* Therefore for `pkgsCross`, `gtest` is never added to the `nativeBuildInputs` but the `cmakeFlags` still request to build the unit tests, cmake searches for gtest, and fails
  ```
  nix-repl> map (drv: drv.pname) pkgsCross.aarch64-multiplatform.minizip-ng.nativeBuildInputs
  [ "cmake" "aarch64-unknown-linux-gnu-pkg-config-wrapper" ]
  ```
* `pkgsStatic` can be executed and so `gtest` is added to `nativeBuildInputs`, but it seems to be of the wrong platform (build instead of host platform). This is correct for executables that need to be run on the build platform (e.g. cmake), but for libraries I would expect the host platform version (`"x86_64-unknown-linux-musl-gtest"`). There seems to be no way to specify this with `checkInputs`.
  ```
  nix-repl> map (drv: drv.pname) pkgsStatic.minizip-ng.nativeBuildInputs
  [ "cmake" "x86_64-unknown-linux-musl-pkg-config-wrapper" "gtest" ]
  ```

The tests build and run correctly, if `gtest` is moved from `checkInputs` to `buildInputs`.
In case of `pkgsCross`, `gtest` is correctly detected during the cmake configure phase (so `MZ_BUILD_TESTS` can stay `ON`), but the `checkPhase` is never executed because it is not supported for the host platform. `gtest` is not added to the runtime closure of the resulting pkg.
In case of `pkgsStatic`, the correct host platform's `gtest` is detected and used, tests are run successfully. But `gtest` is added to the closure of the resulting pkg.

```diff
diff --git a/pkgs/development/libraries/minizip-ng/default.nix b/pkgs/development/libraries/minizip-ng/default.nix
index 2d1b06271a0..16d08294a11 100644
--- a/pkgs/development/libraries/minizip-ng/default.nix
+++ b/pkgs/development/libraries/minizip-ng/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
   ];

   nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [ zlib bzip2 xz zstd openssl ];
+  buildInputs = [ zlib bzip2 xz zstd openssl gtest ];

   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=${if stdenv.hostPlatform.isStatic then "OFF" else "ON"}"
@@ -62,7 +62,6 @@ stdenv.mkDerivation rec {
   '';

   doCheck = true;
-  checkInputs = [ gtest ];
   enableParallelChecking = false;

   meta = with lib; {
```

An alternative is to disable unit tests whenever `buildPlatform != hostPlatform`, i.e. even if we could run them as for `pkgsStatic`. This defeats the purpose of the `canExecute` logic in make-derivation.nix, but appears to me to be the cleanest workaround for now.

```diff
diff --git a/pkgs/development/libraries/minizip-ng/default.nix b/pkgs/development/libraries/minizip-ng/default.nix
index 2d1b06271a0..1b85a54c0a2 100644
--- a/pkgs/development/libraries/minizip-ng/default.nix
+++ b/pkgs/development/libraries/minizip-ng/default.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
     fi
   '';

-  doCheck = true;
+  doCheck = stdenv.buildPlatform == stdenv.hostPlatform;
   checkInputs = [ gtest ];
   enableParallelChecking = false;
```
