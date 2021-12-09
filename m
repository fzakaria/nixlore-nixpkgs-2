From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.freezegun: Fix python3.10 compat
Date: Thu, 09 Dec 2021 20:40:20 +0000
Message-ID: <149922.patch.d4db04ce91d0@nixpkgs.nixlore.dev>
In-Reply-To: <149922@nixpkgs.nixlore.dev>
References: <149922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149922/commits/d4db04ce91d09ac9141fba2af3e07be8d42f07a4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes decorate_class for Python 3.10, where the staticmethod decorator
is callable.
---
 pkgs/development/python-modules/freezegun/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/freezegun/default.nix b/pkgs/development/python-modules/freezegun/default.nix
index 742506b6089d..548085a8fb65 100644
--- a/pkgs/development/python-modules/freezegun/default.nix
+++ b/pkgs/development/python-modules/freezegun/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , pythonOlder
 , fetchPypi
+, fetchpatch
 , python-dateutil
 , pytestCheckHook
 }:
@@ -16,6 +17,14 @@ buildPythonPackage rec {
     sha256 = "177f9dd59861d871e27a484c3332f35a6e3f5d14626f2bf91be37891f18927f3";
   };
 
+  patches = [
+    (fetchpatch {
+      # https://github.com/spulec/freezegun/issues/396
+      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/dev-python/freezegun/files/freezegun-1.1.0-py310.patch?id=d030418412529d09801fc2fda2201e525c25ad2d";
+      sha256 = "sha256:1ybxqbsn3cz2w25x9wwxi0kzfn9q5ldagb1crbhxy25wyw8s1801";
+    })
+  ];
+
   propagatedBuildInputs = [ python-dateutil ];
   checkInputs = [ pytestCheckHook ];
 
