From: "Sunghoon Kang" <me@hoon.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] flutter: revert patch changes
Date: Fri, 29 Sep 2023 07:29:30 +0000
Message-ID: <257991.patch.c18a82627815@nixpkgs.nixlore.dev>
In-Reply-To: <257991@nixpkgs.nixlore.dev>
References: <257991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257991/commits/c18a826278151566a69494fee3b3edb09cb71f62
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sunghoon Kang <me@hoon.dev>
(cherry picked from commit 77618bd28b141f57d39e037f60dba74b2bfbe3d1)
---
 .../compilers/flutter/patches/flutter3/move-cache.patch     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/flutter/patches/flutter3/move-cache.patch b/pkgs/development/compilers/flutter/patches/flutter3/move-cache.patch
index b7c9c5873945..cc6e5e8f49e0 100644
--- a/pkgs/development/compilers/flutter/patches/flutter3/move-cache.patch
+++ b/pkgs/development/compilers/flutter/patches/flutter3/move-cache.patch
@@ -7,7 +7,7 @@ index dd80b1e46e..8e54517765 100644
  import 'convert.dart';
  import 'features.dart';
 +import 'globals.dart' as globals;
-
+ 
  const String kFlutterRootEnvironmentVariableName = 'FLUTTER_ROOT'; // should point to //flutter/ (root of flutter/flutter repo)
  const String kFlutterEngineEnvironmentVariableName = 'FLUTTER_ENGINE'; // should point to //engine/src/ (root of flutter/engine repo)
 @@ -318,8 +319,13 @@ class Cache {
@@ -26,7 +26,7 @@ index dd80b1e46e..8e54517765 100644
        _lock = lockFile.openSync(mode: FileMode.write);
      } on FileSystemException catch (e) {
 @@ -378,8 +384,7 @@ class Cache {
-
+ 
    String get devToolsVersion {
      if (_devToolsVersion == null) {
 -      const String devToolsDirPath = 'dart-sdk/bin/resources/devtools';
@@ -40,7 +40,7 @@ index 1c31c1b5db..76c7210d3b 100644
 --- a/packages/flutter_tools/lib/src/cache.dart
 +++ b/packages/flutter_tools/lib/src/cache.dart
 @@ -529,6 +529,11 @@ class Cache {
-
+ 
    /// Return the top-level directory in the cache; this is `bin/cache`.
    Directory getRoot() {
 +    const Platform platform = LocalPlatform();
