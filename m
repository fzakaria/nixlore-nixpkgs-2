From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] arangodb: add updateScript, remove spurious rec
Date: Wed, 13 Sep 2023 20:00:00 +0000
Message-ID: <255012.patch.22cb20423002@nixpkgs.nixlore.dev>
In-Reply-To: <255012@nixpkgs.nixlore.dev>
References: <255012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255012/commits/22cb20423002a9cff783f3fcf6a81b8c49853cd1
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/arangodb/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/arangodb/default.nix b/pkgs/servers/nosql/arangodb/default.nix
index 74d832803b1d..c6fc63eb19c3 100644
--- a/pkgs/servers/nosql/arangodb/default.nix
+++ b/pkgs/servers/nosql/arangodb/default.nix
@@ -9,6 +9,7 @@
 , openssl
 , zlib
 , cmake
+, gitUpdater
 , python3
 , perl
 , snappy
@@ -28,11 +29,13 @@ let
     if targetArchitecture == null
     then defaultTargetArchitecture
     else targetArchitecture;
+
+  version = "3.10.5.2";
 in
 
-gcc10Stdenv.mkDerivation rec {
+gcc10Stdenv.mkDerivation {
   pname = "arangodb";
-  version = "3.10.5.2";
+  inherit version;
 
   src = fetchFromGitHub {
     repo = "arangodb";
@@ -74,6 +77,10 @@ gcc10Stdenv.mkDerivation rec {
     "-DHAVE_SSE42=${if gcc10Stdenv.targetPlatform.sse4_2Support then "ON" else "OFF"}"
   ];
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
   meta = with lib; {
     homepage = "https://www.arangodb.com";
     description = "A native multi-model database with flexible data models for documents, graphs, and key-values";
