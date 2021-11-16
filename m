From: =?utf-8?q?Kristoffer_F=C3=B8llesdal?= <kfollesdal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.databricks-connect_7: init at 7.3.28
Date: Tue, 16 Nov 2021 14:32:13 +0000
Message-ID: <146250.patch.15320fb2abbe@nixpkgs.nixlore.dev>
In-Reply-To: <146250@nixpkgs.nixlore.dev>
References: <146250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146250/commits/15320fb2abbea0822954e51505a872f5790dc46c
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/databricks-connect/default.nix            | 5 +++++
 pkgs/top-level/python-packages.nix                           | 1 +
 2 files changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/databricks-connect/default.nix b/pkgs/development/python-modules/databricks-connect/default.nix
index 75f0593de8be..2234736f3f61 100644
--- a/pkgs/development/python-modules/databricks-connect/default.nix
+++ b/pkgs/development/python-modules/databricks-connect/default.nix
@@ -35,6 +35,11 @@ let
     };
   };
 in {
+  databricks-connect_7 = mkDatabricks {
+    version = "7.3.28";
+    sha256 = "sha256-JtsmcvvseJYPm/AAgKCvwvTPaxOd6srb2zHKTJVwgDQ=";
+  };
+
   databricks-connect_9 = mkDatabricks {
     version = "9.1.3";
     sha256 = "sha256-awA8zX6a4n2CkWSrfG9bE+QKUyVBAQae2k+deBeErX8=";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cefe31f4b770..5abb90ed86d9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1911,6 +1911,7 @@ in {
   databricks-connect = (callPackage ../development/python-modules/databricks-connect { }).databricks-connect_9;
 
   inherit (callPackage ../development/python-modules/databricks-connect { })
+    databricks-connect_7
     databricks-connect_9
   ;
 
