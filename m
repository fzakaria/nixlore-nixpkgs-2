From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.xapp: fix update script
Date: Fri, 23 Jun 2023 09:40:32 +0000
Message-ID: <239327.patch.50c30faaebe1@nixpkgs.nixlore.dev>
In-Reply-To: <239327@nixpkgs.nixlore.dev>
References: <239327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239327/commits/50c30faaebe12770637e0a1c01e8e5a7f69960f6
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tags like master.mint21 are mutable and should be ignored.
---
 pkgs/development/python-modules/xapp/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/xapp/default.nix b/pkgs/development/python-modules/xapp/default.nix
index cc8e3b62c45b..58de4e7124ad 100644
--- a/pkgs/development/python-modules/xapp/default.nix
+++ b/pkgs/development/python-modules/xapp/default.nix
@@ -10,6 +10,7 @@
 , gobject-introspection
 , xapp
 , polkit
+, gitUpdater
 }:
 
 buildPythonPackage rec {
@@ -53,6 +54,10 @@ buildPythonPackage rec {
   doCheck = false;
   pythonImportsCheck = [ "xapp" ];
 
+  passthru.updateScript = gitUpdater {
+    ignoredVersions = "^master.*";
+  };
+
   meta = with lib; {
     homepage = "https://github.com/linuxmint/python-xapp";
     description = "Cross-desktop libraries and common resources for python";
