From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vit: needs py3.7 now, drop pytz/tzlocal
Date: Mon, 18 Apr 2022 13:59:27 +0000
Message-ID: <169204.patch.bb0fbcc792db@nixpkgs.nixlore.dev>
In-Reply-To: <169204@nixpkgs.nixlore.dev>
References: <169204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169204/commits/bb0fbcc792db4bd001d7caeea43f650aae340a00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See:
https://github.com/vit-project/vit/releases/tag/v2.2.0
---
 pkgs/applications/misc/vit/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/vit/default.nix b/pkgs/applications/misc/vit/default.nix
index 2233faeb0561..890a69f3b161 100644
--- a/pkgs/applications/misc/vit/default.nix
+++ b/pkgs/applications/misc/vit/default.nix
@@ -9,7 +9,7 @@ with python3Packages;
 buildPythonApplication rec {
   pname = "vit";
   version = "2.2.0";
-  disabled = lib.versionOlder python.version "3.6";
+  disabled = lib.versionOlder python.version "3.7";
 
   src = fetchPypi {
     inherit pname version;
@@ -17,9 +17,7 @@ buildPythonApplication rec {
   };
 
   propagatedBuildInputs = [
-    pytz
     tasklib
-    tzlocal
     urwid
   ];
 
