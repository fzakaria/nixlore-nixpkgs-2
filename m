From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.huey: use pyproject format
Date: Sat, 11 Feb 2023 05:41:48 +0000
Message-ID: <215771.patch.b43835bff722@nixpkgs.nixlore.dev>
In-Reply-To: <215771@nixpkgs.nixlore.dev>
References: <215771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215771/commits/b43835bff722a86b4fb37f7f278b28d6464d4f2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/huey/default.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/huey/default.nix b/pkgs/development/python-modules/huey/default.nix
index 1be0ddbfc469..a622017bebcf 100644
--- a/pkgs/development/python-modules/huey/default.nix
+++ b/pkgs/development/python-modules/huey/default.nix
@@ -1,16 +1,29 @@
-{ lib, buildPythonPackage, fetchFromGitHub, redis }:
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools
+, wheel
+, redis
+}:
 
 buildPythonPackage rec {
   pname = "huey";
   version = "2.4.5";
 
+  format = "pyproject";
+
   src = fetchFromGitHub {
     owner = "coleifer";
     repo = pname;
     rev = "refs/tags/${version}";
-    sha256 = "sha256-7ZMkA5WzWJKSwvpOoZYQO9JgedCdxNGrkFuPmYm4aRE=";
+    hash = "sha256-7ZMkA5WzWJKSwvpOoZYQO9JgedCdxNGrkFuPmYm4aRE=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
   propagatedBuildInputs = [ redis ];
 
   # connects to redis
