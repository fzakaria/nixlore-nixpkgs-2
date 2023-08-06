From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.pyfuse3: use pyproject format
Date: Sun, 06 Aug 2023 20:01:51 +0000
Message-ID: <247571.patch.0dc3b107df04@nixpkgs.nixlore.dev>
In-Reply-To: <247571@nixpkgs.nixlore.dev>
References: <247571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247571/commits/0dc3b107df044ee11e15b3b51ccf4f1ad439bfaa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfuse3/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyfuse3/default.nix b/pkgs/development/python-modules/pyfuse3/default.nix
index 0f7632d64937..7df84ea78abd 100644
--- a/pkgs/development/python-modules/pyfuse3/default.nix
+++ b/pkgs/development/python-modules/pyfuse3/default.nix
@@ -4,6 +4,7 @@
 , fetchFromGitHub
 , cython_3
 , pkg-config
+, setuptools
 , fuse3
 , trio
 , python
@@ -18,7 +19,7 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.8";
 
-  format = "setuptools";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "libfuse";
@@ -35,6 +36,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     cython_3
     pkg-config
+    setuptools
   ];
 
   buildInputs = [ fuse3 ];
