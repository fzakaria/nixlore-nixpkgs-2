From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] protobuf: move abseil-cpp to propagatedBuildInputs
Date: Thu, 10 Aug 2023 07:16:46 +0000
Message-ID: <248306.patch.61f38f6046f0@nixpkgs.nixlore.dev>
In-Reply-To: <248306@nixpkgs.nixlore.dev>
References: <248306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248306/commits/61f38f6046f0441bf59b008b0597920d94263ddf
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/generic-v3-cmake.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/protobuf/generic-v3-cmake.nix b/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
index cca7a1eaa92c..7270f0cbf607 100644
--- a/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
+++ b/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
@@ -68,10 +68,13 @@ let
     ];
 
     buildInputs = [
-      abseil-cpp
       zlib
     ];
 
+    propagatedBuildInputs = [
+      abseil-cpp
+    ];
+
     cmakeDir = if lib.versionOlder version "3.22" then "../cmake" else null;
     cmakeFlags = [
       "-Dprotobuf_ABSL_PROVIDER=package"
