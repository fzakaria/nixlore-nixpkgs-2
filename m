From: "Brian Leung" <leungbk@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spdlog: 1.9.2 -> 1.10.0
Date: Thu, 14 Apr 2022 04:56:28 +0000
Message-ID: <168586.patch.a839c59d4ecf@nixpkgs.nixlore.dev>
In-Reply-To: <168586@nixpkgs.nixlore.dev>
References: <168586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168586/commits/a839c59d4ecfa9bdef0980044289a3d46a306156
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/spdlog/default.nix | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/spdlog/default.nix b/pkgs/development/libraries/spdlog/default.nix
index 6ef4f4af43ae..d129f47cd26e 100644
--- a/pkgs/development/libraries/spdlog/default.nix
+++ b/pkgs/development/libraries/spdlog/default.nix
@@ -1,7 +1,7 @@
-{ lib, stdenv, fetchFromGitHub, cmake, fmt_8, fetchpatch }:
+{ lib, stdenv, fetchFromGitHub, cmake, fmt_8 }:
 
 let
-  generic = { version, sha256, patches ? [] }:
+  generic = { version, sha256 }:
     stdenv.mkDerivation {
       pname = "spdlog";
       inherit version;
@@ -13,8 +13,6 @@ let
         inherit sha256;
       };
 
-      inherit patches;
-
       nativeBuildInputs = [ cmake ];
       # spdlog <1.3 uses a bundled version of fmt
       propagatedBuildInputs = lib.optional (lib.versionAtLeast version "1.3") fmt_8;
@@ -51,15 +49,8 @@ let
 in
 {
   spdlog_1 = generic {
-    version = "1.9.2";
-    sha256 = "sha256-GSUdHtvV/97RyDKy8i+ticnSlQCubGGWHg4Oo+YAr8Y=";
-    patches = [
-      # glibc 2.34 compat
-      (fetchpatch {
-        url = "https://github.com/gabime/spdlog/commit/d54b8e89c058f3cab2b32b3e9a2b49fd171d5895.patch";
-        sha256 = "sha256-pb7cREF90GXb5Mbs8xFLQ+eLo6Xum13/xYa8JUgJlbI=";
-      })
-    ];
+    version = "1.10.0";
+    sha256 = "sha256-c6s27lQCXKx6S1FhZ/LiKh14GnXMhZtD1doltU4Avws=";
   };
 
   spdlog_0 = generic {
