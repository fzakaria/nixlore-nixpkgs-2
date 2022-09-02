From: "ash" <ash@sorrel.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] Revert "python3Packages.mistune_0_8: mark knownVulnerabilities CVE-2022-34749"
Date: Fri, 02 Sep 2022 22:31:27 +0000
Message-ID: <189519.patch.34030414ddf1@nixpkgs.nixlore.dev>
In-Reply-To: <189519@nixpkgs.nixlore.dev>
References: <189519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189519/commits/34030414ddf1ad9afc898fa94e97e548c27dfda5
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit db8c23037a5d162d2cb380300102e5ac9b049ebb.

Mistune 0.8.4 is not vulnerable to CVE-2022-34749, only 2.0.x versions
of Mistune are.
---
 pkgs/development/python-modules/mistune/common.nix  | 12 ++----------
 pkgs/development/python-modules/mistune/default.nix |  3 ---
 2 files changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/mistune/common.nix b/pkgs/development/python-modules/mistune/common.nix
index 24508372d9a4..9610b735c79b 100644
--- a/pkgs/development/python-modules/mistune/common.nix
+++ b/pkgs/development/python-modules/mistune/common.nix
@@ -1,12 +1,4 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, nose
-, version
-, sha256
-, format ? "setuptools"
-, extraMeta ? {}
-}:
+{ lib, buildPythonPackage, fetchPypi, nose, version, sha256, format ? "setuptools" }:
 
 buildPythonPackage rec {
   inherit version format;
@@ -23,5 +15,5 @@ buildPythonPackage rec {
     description = "The fastest markdown parser in pure Python";
     homepage = "https://github.com/lepture/mistune";
     license = licenses.bsd3;
-  } // extraMeta;
+  };
 }
diff --git a/pkgs/development/python-modules/mistune/default.nix b/pkgs/development/python-modules/mistune/default.nix
index 515844443f12..537a3e9859e6 100644
--- a/pkgs/development/python-modules/mistune/default.nix
+++ b/pkgs/development/python-modules/mistune/default.nix
@@ -2,9 +2,6 @@ self: rec {
   mistune_0_8 = self.callPackage ./common.nix {
     version = "0.8.4";
     sha256 = "59a3429db53c50b5c6bcc8a07f8848cb00d7dc8bdb431a4ab41920d201d4756e";
-    extraMeta = {
-      knownVulnerabilities = [ "CVE-2022-34749" ];
-    };
   };
   mistune_2_0 = self.callPackage ./common.nix {
     version = "2.0.4";
