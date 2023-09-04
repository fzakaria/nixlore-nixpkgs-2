From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] protobuf: add grpc as reverse dependency to passthru.tests
Date: Mon, 04 Sep 2023 05:13:15 +0000
Message-ID: <253225.patch.301b33cd74a7@nixpkgs.nixlore.dev>
In-Reply-To: <253225@nixpkgs.nixlore.dev>
References: <253225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253225/commits/301b33cd74a7f48e713ec69d0954ba1f4c492726
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/generic-v3-cmake.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/protobuf/generic-v3-cmake.nix b/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
index 0c15dd6a55cfb..d84540b8620e0 100644
--- a/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
+++ b/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
@@ -15,6 +15,7 @@
 
   # downstream dependencies
 , python3
+, grpc
 
 , ...
 }:
@@ -89,6 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
       pythonProtobuf = python3.pkgs.protobuf.override (_: {
         protobuf = finalAttrs.finalPackage;
       });
+      inherit grpc;
     };
 
     inherit abseil-cpp;
