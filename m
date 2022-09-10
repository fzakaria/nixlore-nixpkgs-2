From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python3Packages.bleak: 0.15.1 -> 0.16.0
Date: Sat, 10 Sep 2022 16:55:25 +0000
Message-ID: <190701.patch.db4a5ee6ba30@nixpkgs.nixlore.dev>
In-Reply-To: <190701@nixpkgs.nixlore.dev>
References: <190701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190701/commits/db4a5ee6ba302b38d5db9b0f40fd81776980fe3e
X-GitHub-Login: stnert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hbldh/bleak/releases/tag/v0.16.0
---
 pkgs/development/python-modules/bleak/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bleak/default.nix b/pkgs/development/python-modules/bleak/default.nix
index bd66c47c6cc1..cb897b31fc81 100644
--- a/pkgs/development/python-modules/bleak/default.nix
+++ b/pkgs/development/python-modules/bleak/default.nix
@@ -1,4 +1,5 @@
 { lib
+, async-timeout
 , bluez
 , buildPythonPackage
 , dbus-next
@@ -10,17 +11,18 @@
 
 buildPythonPackage rec {
   pname = "bleak";
-  version = "0.15.1";
-  format = "setuptools";
+  version = "0.16.0";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-2MjYjeDyKhW9E1ugVsTlsvufFRGSg97yGx7X1DwA1ZA=";
+    hash = "sha256-pUn0PjxdjeRkxytLkFU0w/R4F0bpgV7NUxtyVd4uGcc=";
   };
 
   propagatedBuildInputs = [
+    async-timeout
     dbus-next
     typing-extensions
   ];
