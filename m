From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] arangodb: 3.9.3 -> 3.10.0
Date: Fri, 11 Aug 2023 18:31:59 +0000
Message-ID: <248568.patch.2b0db223b769@nixpkgs.nixlore.dev>
In-Reply-To: <248568@nixpkgs.nixlore.dev>
References: <248568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248568/commits/2b0db223b769c9f81dff8fd5a761b721ad6eaa70
X-GitHub-Login: arunabh98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/arangodb/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/nosql/arangodb/default.nix b/pkgs/servers/nosql/arangodb/default.nix
index d59af74897e2..303a2fddd21d 100644
--- a/pkgs/servers/nosql/arangodb/default.nix
+++ b/pkgs/servers/nosql/arangodb/default.nix
@@ -1,4 +1,5 @@
 { gcc10Stdenv
+, git
 , lib
 , fetchFromGitHub
 , openssl
@@ -13,16 +14,17 @@
 
 gcc10Stdenv.mkDerivation rec {
   pname = "arangodb";
-  version = "3.9.3";
+  version = "3.10.0";
 
   src = fetchFromGitHub {
     repo = "arangodb";
     owner = "arangodb";
     rev = "v${version}";
-    sha256 = "078bs8m045ym0ka0n3n1wvzr8gri09bcs574kdzy8z3rrngvp82m";
+    sha256 = "0vjdiarfnvpfl4hnqgr7jigxgq3b3zhx88n8liv1zqa1nlvykfrb";
+    fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ cmake perl python3 which ];
+  nativeBuildInputs = [ cmake git perl python3 which ];
 
   buildInputs = [ openssl zlib snappy lzo ];
 
