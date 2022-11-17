From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] python310Packages.owslib: Propagate lxml
Date: Thu, 17 Nov 2022 22:14:15 +0000
Message-ID: <201686.patch.b314f2edd218@nixpkgs.nixlore.dev>
In-Reply-To: <201686@nixpkgs.nixlore.dev>
References: <201686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201686/commits/b314f2edd218f6e68eb38e3aa0717770e0af1e09
X-GitHub-Login: tim-tx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missing dependency made the build fail.

(cherry picked from commit fe2aa695b5e0be6246b227bee75f0736d3e9a523)
---
 pkgs/development/python-modules/owslib/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/owslib/default.nix b/pkgs/development/python-modules/owslib/default.nix
index 45efb9a401a5..beecdb867c69 100644
--- a/pkgs/development/python-modules/owslib/default.nix
+++ b/pkgs/development/python-modules/owslib/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, lxml
 , pyproj
 , pytestCheckHook
 , python-dateutil
@@ -31,6 +32,7 @@ buildPythonPackage rec {
   '';
 
   propagatedBuildInputs = [
+    lxml
     pyproj
     python-dateutil
     pytz
