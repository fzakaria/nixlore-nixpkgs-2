From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "python3Packages.sphinx: Fix tests after certifi patch"
Date: Fri, 09 Dec 2022 12:33:30 +0000
Message-ID: <205295.patch.8b9cf3b0ab48@nixpkgs.nixlore.dev>
In-Reply-To: <205295@nixpkgs.nixlore.dev>
References: <205295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205295/commits/8b9cf3b0ab48c5944567fc5124f00347434a8425
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 5313e0bdffbc1553f3f66cc719e47844d19373f1.
---
 pkgs/development/python-modules/sphinx/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index 5edfaa251515..5a27f04bd0ee 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -95,9 +95,6 @@ buildPythonPackage rec {
 
   preCheck = ''
     export HOME=$(mktemp -d)
-
-    # Unset dummy cert file path set in stdenv, that confuses certifi
-    unset NIX_SSL_CERT_FILE
   '';
 
   disabledTests = [
