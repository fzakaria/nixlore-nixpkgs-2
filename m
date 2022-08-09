From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgsStatic.rapidjson: fix build
Date: Tue, 09 Aug 2022 16:19:21 +0000
Message-ID: <185812.patch.c52294359c01@nixpkgs.nixlore.dev>
In-Reply-To: <185812@nixpkgs.nixlore.dev>
References: <185812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185812/commits/c52294359c012f330ee7e9a2e2cacf8ef9c6ffc8
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The library itself compiles fine, but the tests don't.
---
 pkgs/development/libraries/rapidjson/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/rapidjson/default.nix b/pkgs/development/libraries/rapidjson/default.nix
index 49cbc7ab764c..de18e3fedd69 100644
--- a/pkgs/development/libraries/rapidjson/default.nix
+++ b/pkgs/development/libraries/rapidjson/default.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DGTEST_SOURCE_DIR=${gtest.dev}/include"
+  ] ++ lib.optionals stdenv.hostPlatform.isStatic [
+    "-DRAPIDJSON_BUILD_TESTS=OFF"
   ];
 
   checkInputs = [
