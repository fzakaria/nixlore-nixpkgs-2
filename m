From: "Jelle Besseling" <jelle@pingiun.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-telegram-bot: 13.5 -> 13.6
Date: Sat, 12 Jun 2021 14:40:05 +0000
Message-ID: <126672.patch.d8ea983988db@nixpkgs.nixlore.dev>
In-Reply-To: <126672@nixpkgs.nixlore.dev>
References: <126672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126672/commits/d8ea983988db849641996d526790321ef9343c68
X-GitHub-Login: pingiun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-telegram-bot/default.nix       | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-telegram-bot/default.nix b/pkgs/development/python-modules/python-telegram-bot/default.nix
index 7fc92a2236b1..d2c659a5787a 100644
--- a/pkgs/development/python-modules/python-telegram-bot/default.nix
+++ b/pkgs/development/python-modules/python-telegram-bot/default.nix
@@ -8,16 +8,17 @@
 , isPy3k
 , tornado
 , urllib3
+, cachetools
 }:
 
 buildPythonPackage rec {
   pname = "python-telegram-bot";
-  version = "13.5";
+  version = "13.6";
   disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-g9v0zUYyf9gYu2ZV8lCAJKCt5o69s1RNo1xGmtwjvds=";
+    hash = "sha256-N8/o+roW+2iotatBoQ54fDhfYpYgDIQlbMVNfBYzRkM=";
   };
 
   propagatedBuildInputs = [
@@ -27,6 +28,7 @@ buildPythonPackage rec {
     future
     tornado
     urllib3
+    cachetools
   ];
 
   # --with-upstream-urllib3 is not working properly
@@ -34,7 +36,8 @@ buildPythonPackage rec {
     rm -r telegram/vendor
 
     substituteInPlace requirements.txt \
-      --replace 'APScheduler==3.6.3' 'APScheduler'
+      --replace 'APScheduler==3.6.3' 'APScheduler' \
+      --replace 'cachetools==4.2.2' 'cachetools'
   '';
 
   setupPyGlobalFlags = "--with-upstream-urllib3";
