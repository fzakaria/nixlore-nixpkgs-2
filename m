From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python27Packages.deprecation: remove unittest2, break on Python 2
Date: Mon, 21 Nov 2022 19:48:07 +0000
Message-ID: <202236.patch.119ea0e3ce21@nixpkgs.nixlore.dev>
In-Reply-To: <202236@nixpkgs.nixlore.dev>
References: <202236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202236/commits/119ea0e3ce21a27420312644bc4ea7b6e00f1b5a
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python2-modules/deprecation/default.nix | 7 -------
 pkgs/top-level/python2-packages.nix                      | 4 ----
 2 files changed, 11 deletions(-)
 delete mode 100644 pkgs/development/python2-modules/deprecation/default.nix

diff --git a/pkgs/development/python2-modules/deprecation/default.nix b/pkgs/development/python2-modules/deprecation/default.nix
deleted file mode 100644
index 8763a066ff8e..000000000000
--- a/pkgs/development/python2-modules/deprecation/default.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{ deprecation, unittest2 }:
-
-deprecation.overridePythonAttrs (oldAttrs: {
-  checkInputs = oldAttrs.checkInputs ++ [
-    unittest2
-  ];
-})
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index bab88db62665..773f8d860f0a 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -27,10 +27,6 @@ with self; with super; {
 
   coverage = callPackage ../development/python2-modules/coverage { };
 
-  deprecation = callPackage ../development/python2-modules/deprecation {
-    inherit deprecation;
-  };
-
   enum = callPackage ../development/python2-modules/enum { };
 
   filelock =  callPackage ../development/python2-modules/filelock { };
