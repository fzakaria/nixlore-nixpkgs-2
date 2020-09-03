From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.catalogue: fix expression
Date: Thu, 03 Sep 2020 21:52:49 +0000
Message-ID: <97050.patch.84296e14174b@nixpkgs.nixlore.dev>
In-Reply-To: <97050@nixpkgs.nixlore.dev>
References: <97050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97050/commits/84296e14174b53aecc78470789220e04064f290d
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/catalogue/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/catalogue/default.nix b/pkgs/development/python-modules/catalogue/default.nix
index 99c3bcfd70be..3af1ada42fd2 100644
--- a/pkgs/development/python-modules/catalogue/default.nix
+++ b/pkgs/development/python-modules/catalogue/default.nix
@@ -4,7 +4,6 @@
 , pythonOlder
 , pytestCheckHook
 , importlib-metadata
-, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -18,7 +17,9 @@ buildPythonPackage rec {
     sha256 = "0d01077dbfca7aa53f3ef4adecccce636bce4f82e5b52237703ab2f56478e56e";
   };
 
-  propagatedBuildInputs = [ importlib-metadata ];
+  propagatedBuildInputs = stdenv.lib.optionals (pythonOlder "3.8") [
+    importlib-metadata
+  ];
 
   checkInputs = [ pytestCheckHook ];
 
