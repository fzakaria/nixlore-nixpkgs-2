From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.gunicorn: replace setuptools with packaging dependency
Date: Sun, 06 Aug 2023 01:15:35 +0000
Message-ID: <247426.patch.2b8a7515d884@nixpkgs.nixlore.dev>
In-Reply-To: <247426@nixpkgs.nixlore.dev>
References: <247426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247426/commits/2b8a7515d884ede294f1ce66558952e80cdf6091
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gunicorn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gunicorn/default.nix b/pkgs/development/python-modules/gunicorn/default.nix
index 26822853ee28..85023bceedda 100644
--- a/pkgs/development/python-modules/gunicorn/default.nix
+++ b/pkgs/development/python-modules/gunicorn/default.nix
@@ -4,8 +4,8 @@
 , pythonOlder
 , eventlet
 , gevent
+, packaging
 , pytestCheckHook
-, setuptools
 }:
 
 buildPythonPackage rec {
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   '';
 
   propagatedBuildInputs = [
-    setuptools
+    packaging
   ];
 
   nativeCheckInputs = [
