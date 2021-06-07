From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc/manual/stdenv: improve cmake documentation
Date: Mon, 07 Jun 2021 00:54:16 +0000
Message-ID: <126032.patch.800c52e92fdc@nixpkgs.nixlore.dev>
In-Reply-To: <126032@nixpkgs.nixlore.dev>
References: <126032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126032/commits/800c52e92fdcb3c15e84dfb279fc85372721f808
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/stdenv.chapter.md | 50 +++++++++++++++++++++++++++++++++++-
 1 file changed, 49 insertions(+), 1 deletion(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index b23c50e83644..91ad8520a75f 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -1057,7 +1057,55 @@ The `validatePkgConfig` hook validates all pkg-config (`.pc`) files in a package
 
 ### cmake
 
-Overrides the default configure phase to run the CMake command. By default, we use the Make generator of CMake. In addition, dependencies are added automatically to CMAKE_PREFIX_PATH so that packages are correctly detected by CMake. Some additional flags are passed in to give similar behavior to configure-based packages. You can disable this hook’s behavior by setting configurePhase to a custom value, or by setting dontUseCmakeConfigure. cmakeFlags controls flags passed only to CMake. By default, parallel building is enabled as CMake supports parallel building almost everywhere. When Ninja is also in use, CMake will detect that and use the ninja generator.
+Overrides the default configure phase to run the CMake command. By default, we use the Make generator of CMake, however, if ninja is present, then the ninja generator will be used instead. In addition, dependencies are added automatically to CMAKE_PREFIX_PATH so that packages are correctly detected by CMake. By default, the cmake configurePhase can be thought of as:
+
+```sh
+mkdir build
+cd build
+cmake .. $cmakeFlags
+```
+
+#### Variables controlling CMake
+
+##### dontUseCmakeConfigure
+
+Avoid running `cmake` during the configure step altogether.
+
+##### cmakeFlags
+
+Flags passed to cmake. `cmakeFlags = "-DBUILD_SHARED_LIB=ON -DENABLE_LTO=ON";`
+
+##### cmakeFlagsArray
+
+Flag array passed to cmake. `cmakeFlagsArray = [ "-DBUILD_SHARED_LIB=ON" "-DENABLE_LTO=ON" ];`
+
+::: note
+::: title
+Caution with whitespace
+:::
+
+The bash stringification will destroy boundaries between whitespace with both `cmakeFlags` and `cmakeFlagsArray`. Ensure to use single quotes `'` to preserve whitespace.
+:::
+
+##### dontUseCmakeBuildDir
+
+Avoid creating and changing directory to `build`.
+
+##### cmakeDir
+
+Set directory which contains the top-level CMakeLists.txt file. Defaults to the parent directory, otherwise the current directory if `dontUseCmakeBuildDir` is set to true. For example, if a project has the cmake files located in a top-level source directory called `cmake/`, then you will want to set the value to `../cmake` so that cmake can reference CMakeLists.txt from the build directory.
+
+##### dontFixCmake
+
+Avoid replacing instances of `/usr` and `/opt` with `/var/empty` in cmake files.
+
+##### dontAddPrefix
+
+Avoid setting `-DCMAKE_INSTALL_PREFIX` to `$prefix`.
+
+##### doCheck
+
+Will run ctest tests when set to true. When set to false, it will avoid building and running tests.
 
 ### xcbuildHook
 
