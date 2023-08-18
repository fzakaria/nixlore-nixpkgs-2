From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.vdirsyncer: add missing build dependencies
Date: Fri, 18 Aug 2023 09:04:18 +0000
Message-ID: <249916.patch.e8b74b418eba@nixpkgs.nixlore.dev>
In-Reply-To: <249916@nixpkgs.nixlore.dev>
References: <249916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249916/commits/e8b74b418eba9d596d0dd45b4f0fb5567f40942e
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vdirsyncer/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
index 9bddbcf39a3c..f1dc4418b268 100644
--- a/pkgs/development/python-modules/vdirsyncer/default.nix
+++ b/pkgs/development/python-modules/vdirsyncer/default.nix
@@ -11,7 +11,9 @@
 , hypothesis
 , pytestCheckHook
 , pytest-subtesthack
+, setuptools
 , setuptools-scm
+, wheel
 , aiostream
 , aiohttp-oauthlib
 , aiohttp
@@ -38,6 +40,12 @@ buildPythonPackage rec {
     sed -i -e '/--cov/d' -e '/--no-cov/d' pyproject.toml
   '';
 
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+    wheel
+  ];
+
   propagatedBuildInputs = [
     atomicwrites
     click
