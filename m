From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyopenssl: use finalAttrs
Date: Sun, 13 Dec 2026 21:29:52 +0000
Message-ID: <602053.patch.c2cdadd1d628@nixpkgs.nixlore.dev>
In-Reply-To: <602053@nixpkgs.nixlore.dev>
References: <602053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602053/commits/c2cdadd1d62880e24d2b76c351582c5896f7ab05
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyopenssl/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyopenssl/default.nix b/pkgs/development/python-modules/pyopenssl/default.nix
index ad6fa7f34498..25d68cdfe43a 100644
--- a/pkgs/development/python-modules/pyopenssl/default.nix
+++ b/pkgs/development/python-modules/pyopenssl/default.nix
@@ -14,7 +14,7 @@
   pytest-rerunfailures,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyopenssl";
   version = "26.5.1";
   pyproject = true;
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pyca";
     repo = "pyopenssl";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-hVlVeNZD8V6hJTJ4JPhIKZHr5x73PcPHBzL8g5yb6FE=";
   };
 
@@ -98,8 +98,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python wrapper around the OpenSSL library";
     homepage = "https://github.com/pyca/pyopenssl";
-    changelog = "https://github.com/pyca/pyopenssl/blob/${version}/CHANGELOG.rst";
+    changelog = "https://github.com/pyca/pyopenssl/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
-}
+})
