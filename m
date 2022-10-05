From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/24] arangodb: use gcc 10 (supported version)
Date: Wed, 05 Oct 2022 23:46:40 +0000
Message-ID: <194670.patch.e1df4f5f210a@nixpkgs.nixlore.dev>
In-Reply-To: <194670@nixpkgs.nixlore.dev>
References: <194670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194670/commits/e1df4f5f210a08e4e1df3a43765d993cfb331fe2
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/arangodb/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/nosql/arangodb/default.nix b/pkgs/servers/nosql/arangodb/default.nix
index 3aae740c236e..4b253624a238 100644
--- a/pkgs/servers/nosql/arangodb/default.nix
+++ b/pkgs/servers/nosql/arangodb/default.nix
@@ -1,4 +1,4 @@
-{ stdenv
+{ gcc10Stdenv
 , lib
 , fetchFromGitHub
 , openssl
@@ -11,7 +11,7 @@
 , which
 }:
 
-stdenv.mkDerivation rec {
+gcc10Stdenv.mkDerivation rec {
   pname = "arangodb";
   version = "3.9.3";
 
@@ -43,8 +43,8 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     # avoid using builder's /proc/cpuinfo
-    "-DHAVE_SSE42=${if stdenv.hostPlatform.sse4_2Support then "ON" else "OFF"}"
-    "-DASM_OPTIMIZATIONS=${if stdenv.hostPlatform.sse4_2Support then "ON" else "OFF"}"
+    "-DHAVE_SSE42=${if gcc10Stdenv.hostPlatform.sse4_2Support then "ON" else "OFF"}"
+    "-DASM_OPTIMIZATIONS=${if gcc10Stdenv.hostPlatform.sse4_2Support then "ON" else "OFF"}"
   ];
 
   enableParallelBuilding = true;
