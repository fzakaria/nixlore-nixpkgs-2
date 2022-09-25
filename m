From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python3Packages.radicale_infcloud: 2017-07-27 -> unstable-2022-04-18
Date: Sun, 25 Sep 2022 18:41:08 +0000
Message-ID: <192923.patch.fe1ecd204f70@nixpkgs.nixlore.dev>
In-Reply-To: <192923@nixpkgs.nixlore.dev>
References: <192923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192923/commits/fe1ecd204f70632ca1aaaeb11b4cf73219098b7a
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../radicale_infcloud/default.nix              | 18 +++++++++++-------
 pkgs/top-level/python-packages.nix             |  4 +++-
 2 files changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/radicale_infcloud/default.nix b/pkgs/development/python-modules/radicale_infcloud/default.nix
index 5d3540e01956..580ab59e630b 100644
--- a/pkgs/development/python-modules/radicale_infcloud/default.nix
+++ b/pkgs/development/python-modules/radicale_infcloud/default.nix
@@ -1,23 +1,27 @@
-{ lib, fetchFromGitHub, buildPythonPackage }:
+{ lib, fetchFromGitHub, buildPythonPackage, radicale }:
 
 buildPythonPackage {
   pname = "radicale_infcloud";
-  version = "2017-07-27";
+  version = "unstable-2022-04-18";
 
   src = fetchFromGitHub {
     owner = "Unrud";
     repo = "RadicaleInfCloud";
-    rev = "972757bf4c6be8b966ee063e3741ced29ba8169f";
-    sha256 = "1c9ql9nv8kwi791akwzd19dcqzd916i7yxzbnrismzw4f5bhgzsk";
+    rev = "53d3a95af5b58cfa3242cef645f8d40c731a7d95";
+    sha256 = "sha256-xzBWIx2OOkCtBjlff1Z0VqgMhxWtgiOKutXUadT3tIo=";
   };
 
-  doCheck = false; # Tries to import radicale, circular dependency
+  propagatedBuildInputs = [ radicale ];
+
+  # has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "radicale" ];
 
   meta = with lib; {
     homepage = "https://github.com/Unrud/RadicaleInfCloud/";
     description = "Integrate InfCloud into Radicale's web interface";
     license = with licenses; [ agpl3 gpl3 ];
-    platforms = platforms.all;
-    maintainers = with maintainers; [ aneeshusa ];
+    maintainers = with maintainers; [ aneeshusa erictapen ];
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 69122a2b0f77..a61cc235d967 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9414,7 +9414,9 @@ in {
 
   rachiopy = callPackage ../development/python-modules/rachiopy { };
 
-  radicale_infcloud = callPackage ../development/python-modules/radicale_infcloud { };
+  radicale_infcloud = callPackage ../development/python-modules/radicale_infcloud {
+    radicale = pkgs.radicale.override { python3 = python; };
+  };
 
   radio_beam = callPackage ../development/python-modules/radio_beam { };
 
