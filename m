From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] python3.pkgs.aiomysql: add build dependencies and fix constraints
Date: Tue, 01 Aug 2023 09:33:14 +0000
Message-ID: <246529.patch.e7b1cf2594f8@nixpkgs.nixlore.dev>
In-Reply-To: <246529@nixpkgs.nixlore.dev>
References: <246529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246529/commits/e7b1cf2594f8d0cc098991c0d7cfee3cc95841d5
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiomysql/default.nix            | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/aiomysql/default.nix b/pkgs/development/python-modules/aiomysql/default.nix
index 3262ec4a1d21..2c610f158530 100644
--- a/pkgs/development/python-modules/aiomysql/default.nix
+++ b/pkgs/development/python-modules/aiomysql/default.nix
@@ -1,10 +1,12 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, fetchpatch
 , pymysql
 , pythonOlder
 , setuptools-scm
 , setuptools-scm-git-archive
+, wheel
 }:
 
 buildPythonPackage rec {
@@ -21,9 +23,21 @@ buildPythonPackage rec {
     hash = "sha256-m/EgoBU3e+s3soXyYtACMDSjJfMLBOk/00qPtgawwQ8=";
   };
 
+  patches = [
+    # Upstream found that setuptools-scm version 7 produces wrong versions,
+    # but I don't know what that means and the build works fine.
+    (fetchpatch {
+      name = "revert-setuptools-scm-constraint.patch";
+      url = "https://github.com/aio-libs/aiomysql/commit/fb85893635d7f9c0da3b1ff8c6d0fc436357633a.patch";
+      hash = "sha256-xsxUydqfYYZ+AS/YyfKSuavyNgKUNySZWDVm6IkA+5o=";
+      revert = true;
+    })
+  ];
+
   nativeBuildInputs = [
     setuptools-scm
     setuptools-scm-git-archive
+    wheel
   ];
 
   propagatedBuildInputs = [
