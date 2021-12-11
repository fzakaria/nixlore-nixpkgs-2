From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] python3.pkgs.diff-match-patch: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:06:26 +0000
Message-ID: <150251.patch.7544151a6fdc@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/7544151a6fdcf255baf580d32edec039ebaa7387
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../python-modules/diff-match-patch/default.nix        | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/diff-match-patch/default.nix b/pkgs/development/python-modules/diff-match-patch/default.nix
index 3e05deb5e2d3..ad9fcedd7ab8 100644
--- a/pkgs/development/python-modules/diff-match-patch/default.nix
+++ b/pkgs/development/python-modules/diff-match-patch/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, python }:
+{ lib, buildPythonPackage, fetchFromGitHub, python }:
 
 buildPythonPackage rec {
   pname = "diff-match-patch";
@@ -10,9 +10,11 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
   };
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "da6f5a01aa586df23dfc89f3827e1cafbb5420be9d87769eeb079ddfd9477a18";
+  src = fetchFromGitHub {
+     owner = "diff-match-patch-python";
+     repo = "diff-match-patch";
+     rev = "v20200713";
+     sha256 = "0834fvsxyw52426lq0qd38vxjk5bpy03sqqg6byayxz5hml1qdqh";
   };
 
   checkPhase = ''
