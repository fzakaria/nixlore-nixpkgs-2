From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mistune_0_8: mark knownVulnerabilities CVE-2022-34749
Date: Thu, 11 Aug 2022 19:27:02 +0000
Message-ID: <186149.patch.9a8c5583edce@nixpkgs.nixlore.dev>
In-Reply-To: <186149@nixpkgs.nixlore.dev>
References: <186149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186149/commits/9a8c5583edce5043feb6b773f9c4a4b15e6fcc7d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit db8c23037a5d162d2cb380300102e5ac9b049ebb)
---
 pkgs/development/python-modules/mistune/common.nix  | 12 ++++++++++--
 pkgs/development/python-modules/mistune/default.nix |  3 +++
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mistune/common.nix b/pkgs/development/python-modules/mistune/common.nix
index 9610b735c79b..24508372d9a4 100644
--- a/pkgs/development/python-modules/mistune/common.nix
+++ b/pkgs/development/python-modules/mistune/common.nix
@@ -1,4 +1,12 @@
-{ lib, buildPythonPackage, fetchPypi, nose, version, sha256, format ? "setuptools" }:
+{ lib
+, buildPythonPackage
+, fetchPypi
+, nose
+, version
+, sha256
+, format ? "setuptools"
+, extraMeta ? {}
+}:
 
 buildPythonPackage rec {
   inherit version format;
@@ -15,5 +23,5 @@ buildPythonPackage rec {
     description = "The fastest markdown parser in pure Python";
     homepage = "https://github.com/lepture/mistune";
     license = licenses.bsd3;
-  };
+  } // extraMeta;
 }
diff --git a/pkgs/development/python-modules/mistune/default.nix b/pkgs/development/python-modules/mistune/default.nix
index 537a3e9859e6..515844443f12 100644
--- a/pkgs/development/python-modules/mistune/default.nix
+++ b/pkgs/development/python-modules/mistune/default.nix
@@ -2,6 +2,9 @@ self: rec {
   mistune_0_8 = self.callPackage ./common.nix {
     version = "0.8.4";
     sha256 = "59a3429db53c50b5c6bcc8a07f8848cb00d7dc8bdb431a4ab41920d201d4756e";
+    extraMeta = {
+      knownVulnerabilities = [ "CVE-2022-34749" ];
+    };
   };
   mistune_2_0 = self.callPackage ./common.nix {
     version = "2.0.4";
