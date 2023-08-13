From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python311Packages.goocalendar: add format and update disabled
Date: Sun, 13 Aug 2023 09:58:06 +0000
Message-ID: <248891.patch.3f38bbf6ae2c@nixpkgs.nixlore.dev>
In-Reply-To: <248891@nixpkgs.nixlore.dev>
References: <248891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248891/commits/3f38bbf6ae2cf3bf99641e0ea585800966a3bf3b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/goocalendar/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/goocalendar/default.nix b/pkgs/development/python-modules/goocalendar/default.nix
index 9e1be50b436b..412b9dbe8969 100644
--- a/pkgs/development/python-modules/goocalendar/default.nix
+++ b/pkgs/development/python-modules/goocalendar/default.nix
@@ -6,14 +6,15 @@
 , gobject-introspection
 , pygobject3
 , goocanvas2
-, isPy3k
+, pythonOlder
  }:
 
 buildPythonPackage rec {
   pname = "GooCalendar";
   version = "0.8.0";
+  format = "setuptools";
 
-  disabled = !isPy3k;
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
