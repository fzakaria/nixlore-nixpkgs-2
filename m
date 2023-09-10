From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] protobuf: add grpc as reverse dependency to passthru.tests
Date: Sun, 10 Sep 2023 19:11:33 +0000
Message-ID: <254447.patch.301b33cd74a7@nixpkgs.nixlore.dev>
In-Reply-To: <254447@nixpkgs.nixlore.dev>
References: <254447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254447/commits/301b33cd74a7f48e713ec69d0954ba1f4c492726
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/generic-v3-cmake.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/protobuf/generic-v3-cmake.nix b/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
index 0c15dd6a55cf..d84540b8620e 100644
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
