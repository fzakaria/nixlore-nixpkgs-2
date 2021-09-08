From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] python3Packages.clang: disable checkPhase since there are no tests
Date: Wed, 08 Sep 2021 05:35:27 +0000
Message-ID: <137069.patch.bc1bff341e3b@nixpkgs.nixlore.dev>
In-Reply-To: <137069@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069/commits/bc1bff341e3bb1e42120d8afc227d175d9badcb0
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clang/common.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/clang/common.nix b/pkgs/development/python-modules/clang/common.nix
index 82a75a6b01a4..1eb0ed22fc14 100644
--- a/pkgs/development/python-modules/clang/common.nix
+++ b/pkgs/development/python-modules/clang/common.nix
@@ -1,7 +1,6 @@
 { buildPythonPackage
 , fetchPypi
 , lib
-, nose
 , sha256
 , version
 }:
@@ -14,12 +13,13 @@ buildPythonPackage rec {
     inherit pname sha256 version;
   };
 
-  checkInputs = [ nose ];
+  # The pypi distribution does not have any tests.
+  doCheck = false;
 
   meta = with lib; {
     description = "Libclang Python bindings";
-    homepage    = "https://clang.llvm.org/";
-    license     = licenses.ncsa;
+    homepage = "https://clang.llvm.org/";
+    license = licenses.ncsa;
     maintainers = with maintainers; [ samuela ];
   };
 }
