From: "Vladyslav M" <dywedir@gra.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] fava: 1.21 -> 1.22.1
Date: Mon, 22 Aug 2022 14:49:57 +0000
Message-ID: <187892.patch.6631511775c4@nixpkgs.nixlore.dev>
In-Reply-To: <187892@nixpkgs.nixlore.dev>
References: <187892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187892/commits/6631511775c4270f65c4333ba22c50ae2a331b64
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a1bf8ce827fdd1996cc75f7971fcdb0f61336cad)
---
 pkgs/applications/office/fava/default.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
index c702c02c147a..e339b2a0c4bf 100644
--- a/pkgs/applications/office/fava/default.nix
+++ b/pkgs/applications/office/fava/default.nix
@@ -1,26 +1,15 @@
-{ lib, python3, fetchpatch }:
+{ lib, python3 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "fava";
-  version = "1.21";
+  version = "1.22.1";
   format = "pyproject";
 
   src = python3.pkgs.fetchPypi {
     inherit pname version;
-    sha256 = "sha256-0aFCKEjmXn6yddgNMi9t4rzqHcN7VBLoz3LEg9apmNY=";
+    sha256 = "sha256-gte1N43b9AokmEqONdvEcaGXDPIeGflsk+wuxDtTeR4=";
   };
 
-  patches = [
-    (fetchpatch {
-      # Update werkzeug compatibility
-      url = "https://github.com/beancount/fava/commit/5a99417a42e1d739b1e57fae2d01ff1d146dcbc2.patch";
-      hash = "sha256-Y6IcxZAcFJEYgT8/xBIABdkP+pUdQX1EgSS5uNdSJUE=";
-      excludes = [
-        ".pre-commit-config.yaml"
-      ];
-    })
-  ];
-
   nativeBuildInputs = with python3.pkgs; [ setuptools-scm ];
 
   propagatedBuildInputs = with python3.pkgs; [
