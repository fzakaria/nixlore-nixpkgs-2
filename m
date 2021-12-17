From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/65] astroid: 2.5.1 -> 2.5.3
Date: Fri, 17 Dec 2021 23:17:00 +0000
Message-ID: <151141.patch.a373ae0c341e@nixpkgs.nixlore.dev>
In-Reply-To: <151141@nixpkgs.nixlore.dev>
References: <151141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151141/commits/a373ae0c341e01fdaba0d1d5efd9833283d9f234
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not update to the latest version from the 2.5.x range,
since the build fails with that. It appears to be trying to access
an url, which is not allowed in the sandbox.

Since this is just a drive-by, I think this is better than keeping
all those packages broken on hydra, since the build is broken with 2.5.1
---
 pkgs/development/python-modules/astroid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/astroid/default.nix b/pkgs/development/python-modules/astroid/default.nix
index d6fda529d5da..ae7b50a43239 100644
--- a/pkgs/development/python-modules/astroid/default.nix
+++ b/pkgs/development/python-modules/astroid/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "astroid";
-  version = "2.5.1";
+  version = "2.5.3";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "cfc35498ee64017be059ceffab0a25bedf7548ab76f2bea691c5565896e7128d";
+    sha256 = "sha256-rWO4VSxwk5VolmgRoIjvC8iA+ZokoAg0q9DjaBtRT5E=";
   };
 
   # From astroid/__pkginfo__.py
