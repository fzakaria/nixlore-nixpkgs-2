From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.angr: don't override unicorn
Date: Wed, 21 Apr 2021 21:07:54 +0000
Message-ID: <120113.patch.75c084447cf8@nixpkgs.nixlore.dev>
In-Reply-To: <120113@nixpkgs.nixlore.dev>
References: <120113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120113/commits/75c084447cf8434a420f414baefc1497472dd190
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not allowed for pythonPackages.
---
 .../development/python-modules/angr/default.nix | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
index ba0b3b68be26..616f78b89b63 100644
--- a/pkgs/development/python-modules/angr/default.nix
+++ b/pkgs/development/python-modules/angr/default.nix
@@ -27,20 +27,6 @@
 , unicorn
 }:
 
-let
-  # Only the pinned release in setup.py works properly
-  unicorn' = unicorn.overridePythonAttrs (old: rec {
-      pname = "unicorn";
-      version = "1.0.2-rc4";
-      src =  fetchFromGitHub {
-        owner = "unicorn-engine";
-        repo = pname;
-        rev = version;
-        sha256 = "17nyccgk7hpc4hab24yn57f1xnmr7kq4px98zbp2bkwcrxny8gwy";
-    };
-  });
-in
-
 buildPythonPackage rec {
   pname = "angr";
   version = "9.0.6281";
@@ -76,7 +62,7 @@ buildPythonPackage rec {
     sqlalchemy
     rpyc
     sortedcontainers
-    unicorn'
+    unicorn
   ];
 
   # Tests have additional requirements, e.g., pypcode and angr binaries
@@ -89,5 +75,6 @@ buildPythonPackage rec {
     homepage = "https://angr.io/";
     license = with licenses; [ bsd2 ];
     maintainers = with maintainers; [ fab ];
+    broken = true; # https://github.com/angr/angr/issues/2541
   };
 }
