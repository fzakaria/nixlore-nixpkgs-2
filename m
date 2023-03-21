From: "Sylvain Fankhauser" <sephi@fhtagn.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] h2o: add passthru.tests
Date: Tue, 21 Mar 2023 13:42:06 +0000
Message-ID: <222354.patch.ac35d7dd3833@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354/commits/ac35d7dd38334ad8b46e57d2d8c4ceb62ac0144d
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/h2o/default.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/http/h2o/default.nix b/pkgs/servers/http/h2o/default.nix
index 1a6ec2057cf5..e348f6d552f5 100644
--- a/pkgs/servers/http/h2o/default.nix
+++ b/pkgs/servers/http/h2o/default.nix
@@ -1,6 +1,14 @@
-{ lib, stdenv, fetchFromGitHub, substituteAll
-, pkg-config, cmake, ninja
-, openssl, libuv, zlib
+{ lib
+, stdenv
+, fetchFromGitHub
+, nixosTests
+, substituteAll
+, pkg-config
+, cmake
+, ninja
+, openssl
+, libuv
+, zlib
 }:
 
 stdenv.mkDerivation rec {
@@ -21,6 +29,10 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  passthru.tests = {
+    inherit (nixosTests) h2o-etag;
+  };
+
   outputs = [ "out" "man" "dev" "lib" ];
 
   nativeBuildInputs = [ pkg-config cmake ninja ];
