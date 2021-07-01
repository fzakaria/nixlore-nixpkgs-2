From: "Daniel Barter" <danielbarter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] patching shared libs
Date: Thu, 01 Jul 2021 16:18:02 +0000
Message-ID: <128896.patch.550444d9b4cc@nixpkgs.nixlore.dev>
In-Reply-To: <128896@nixpkgs.nixlore.dev>
References: <128896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128896/commits/550444d9b4cc309dc7da76e56555b6bc289a5507
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mip/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mip/default.nix b/pkgs/development/python-modules/mip/default.nix
index ccbda03e51d8..87855930d8c0 100644
--- a/pkgs/development/python-modules/mip/default.nix
+++ b/pkgs/development/python-modules/mip/default.nix
@@ -1,8 +1,10 @@
 { lib
 , fetchPypi
 , buildPythonPackage
-, setuptools_scm
+, setuptools-scm
 , cffi
+, zlib
+, autoPatchelfHook
 }:
 
 buildPythonPackage rec {
@@ -14,12 +16,14 @@ buildPythonPackage rec {
     sha256 = "0ynczcabpxqwg797wscw1gck4wg574wc2zyp77qsas8jv7xb6b5j";
   };
 
-  buildInputs = [ setuptools_scm cffi ];
+  buildInputs = [ setuptools-scm zlib cffi ];
+  nativeBuildInputs = [ autoPatchelfHook ];
+
   doCheck = false;
 
   meta = with lib; {
     homepage = "https://github.com/coin-or/python-mip";
-    description = "MIP is a collection of tools for Mixed-Integer Linear programs.";
+    description = "Collection of tools for Mixed-Integer Linear programs";
     maintainers = with maintainers; [ danielbarter ];
     license = licenses.mit;
   };
