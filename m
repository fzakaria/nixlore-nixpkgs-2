From: "adarshb20" <adarshb@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] arangodb default.nix reformat
Date: Tue, 15 Nov 2022 12:36:53 +0000
Message-ID: <201310.patch.a704d020bd8f@nixpkgs.nixlore.dev>
In-Reply-To: <201310@nixpkgs.nixlore.dev>
References: <201310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201310/commits/a704d020bd8f0eef306c7ba69fe58ec8a6206cf5
X-GitHub-Login: adarshb20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/arangodb/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/nosql/arangodb/default.nix b/pkgs/servers/nosql/arangodb/default.nix
index cf2738af1813..d678c6cb192a 100644
--- a/pkgs/servers/nosql/arangodb/default.nix
+++ b/pkgs/servers/nosql/arangodb/default.nix
@@ -1,7 +1,7 @@
-{ stdenv, lib, fetchFromGitHub, openssl, zlib, cmake, python3, perl, snappy, lzo, which, gcc10Stdenv}:
+{ stdenv, lib, fetchFromGitHub, openssl, zlib, cmake, python3, perl, snappy, lzo, which }:
 
 let
-  common = { version, sha256 }: gcc10Stdenv.mkDerivation {
+  common = { version, sha256 }: stdenv.mkDerivation {
     pname = "arangodb";
     inherit version;
 
@@ -47,8 +47,9 @@ let
       maintainers = [ maintainers.flosse ];
     };
   };
-in
-  arangodb_9_3 {
+in {
+  arangodb_9_3 = common {
     version = "3.9.3";
     sha256 = "078bs8m045ym0ka0n3n1wvzr8gri09bcs574kdzy8z3rrngvp82m";
-  }
+  };
+}
