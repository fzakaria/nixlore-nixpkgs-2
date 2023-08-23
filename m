From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] or-tools: use protobuf 3.21
Date: Wed, 23 Aug 2023 02:26:33 +0000
Message-ID: <250882.patch.c58bcce32039@nixpkgs.nixlore.dev>
In-Reply-To: <250882@nixpkgs.nixlore.dev>
References: <250882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250882/commits/c58bcce320396b4ed24c6c15d63e7a8e94a8f3b0
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OR-Tools 9.4 is not compatible with Protobuf 3.23. 9.7 is the latest
version, but it requires quite a bit of work to package, so we should just
pin Protobuf 3.21 for now to get things building again.
---
 pkgs/development/libraries/science/math/or-tools/default.nix | 2 +-
 pkgs/top-level/all-packages.nix                              | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/or-tools/default.nix b/pkgs/development/libraries/science/math/or-tools/default.nix
index 92588307ca571..55438c63a5e0c 100644
--- a/pkgs/development/libraries/science/math/or-tools/default.nix
+++ b/pkgs/development/libraries/science/math/or-tools/default.nix
@@ -88,7 +88,7 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [
     abseil-cpp
     protobuf
-    python.pkgs.protobuf
+    (python.pkgs.protobuf.override { protobuf = protobuf; })
     python.pkgs.numpy
   ];
   nativeCheckInputs = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 274311f5b4d5d..24cb1cdc21607 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39271,6 +39271,7 @@ with pkgs;
 
   or-tools = callPackage ../development/libraries/science/math/or-tools {
     python = python3;
+    protobuf = protobuf3_21;
     # or-tools builds with -std=c++20, so abseil-cpp must
     # also be built that way
     abseil-cpp = abseil-cpp_202206.override {
