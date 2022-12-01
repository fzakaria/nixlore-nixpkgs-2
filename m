From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python27Packages.ciso8601: remove unittest2, break on Python 2
Date: Thu, 01 Dec 2022 18:57:27 +0000
Message-ID: <203984.patch.d4d847a648d4@nixpkgs.nixlore.dev>
In-Reply-To: <203984@nixpkgs.nixlore.dev>
References: <203984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203984/commits/d4d847a648d40ee33d1c5e11d0b73b9a195fd415
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes a temporary workaround for Python 2.7. In version 2.3.0,
which will be the next release, unittest2 isn't needed unambiguously.
---
 pkgs/development/python2-modules/ciso8601/default.nix | 7 -------
 pkgs/top-level/python2-packages.nix                   | 4 ----
 2 files changed, 11 deletions(-)
 delete mode 100644 pkgs/development/python2-modules/ciso8601/default.nix

diff --git a/pkgs/development/python2-modules/ciso8601/default.nix b/pkgs/development/python2-modules/ciso8601/default.nix
deleted file mode 100644
index ece9dc571e28..000000000000
--- a/pkgs/development/python2-modules/ciso8601/default.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{ ciso8601, unittest2 }:
-
-ciso8601.overridePythonAttrs (oldAttrs: {
-  checkInputs = oldAttrs.checkInputs ++ [
-    unittest2
-  ];
-})
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index fb3f46e45d18..773f8d860f0a 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -19,10 +19,6 @@ with self; with super; {
 
   cheetah = callPackage ../development/python2-modules/cheetah { };
 
-  ciso8601 = callPackage ../development/python2-modules/ciso8601 {
-    inherit ciso8601;
-  };
-
   configparser = callPackage ../development/python2-modules/configparser { };
 
   construct = callPackage ../development/python2-modules/construct { };
