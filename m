From: "Arcade Wise" <l3gacy.b3ta@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] gay: init on 1.2.8
Date: Mon, 16 Aug 2021 23:41:59 +0000
Message-ID: <134375.patch.946a12f20d4d@nixpkgs.nixlore.dev>
In-Reply-To: <134375@nixpkgs.nixlore.dev>
References: <134375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134375/commits/946a12f20d4d6c03e4bafb22eb4339467a49a4a0
X-GitHub-Login: l3gacyb3ta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ------
 pkgs/tools/misc/gay/default.nix | 6 +++---
 pkgs/top-level/all-packages.nix | 2 +-
 3 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0a95064a8c75..9bf862302d6b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5917,12 +5917,6 @@
     githubId = 72546287;
     name = "L3af";
   };
-  l3gacyb3ta = {
-    email = "arcade@omg.lol";
-    github = "l3gacyb3ta";
-    githubId = 58434499;
-    name = "Arcade Wise";
-  };
   lach = {
     email = "iam@lach.pw";
     github = "CertainLach";
diff --git a/pkgs/tools/misc/gay/default.nix b/pkgs/tools/misc/gay/default.nix
index b5d7f85c2638..c39a2d44f6bd 100644
--- a/pkgs/tools/misc/gay/default.nix
+++ b/pkgs/tools/misc/gay/default.nix
@@ -3,7 +3,7 @@
 buildPythonPackage rec {
   pname = "gay";
   version = "1.2.8";
-  
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "07ay0xjjjrm7qxz4c10s5mn2029rqq4m5ai26ypi5dh91al0g0pz";
@@ -13,12 +13,12 @@ buildPythonPackage rec {
 
   meta = with lib; {
     homepage = "https://github.com/ms-jpq/gay";
-    description = "Colour your text / terminal to be more gay.";
+    description = "Colour your text / terminal to be more gay";
     longDescription = ''
       Colour your text / terminal to be more gay.
       Gayer version of lolcat.
     '';
-    license = licenses.publicDomain;
+    license = licenses.mit;
     maintainers = with maintainers; [ l3gacyb3ta ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89d7a82d7f7c..a0cfba2d8ffd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1547,7 +1547,7 @@ with pkgs;
   fxlinuxprintutil = callPackage ../tools/misc/fxlinuxprintutil { };
 
   gay = callPackage ../tools/misc/gay {
-    inherit (python38Packages) buildPythonPackage fetchPypi;
+    inherit (python3Packages) buildPythonPackage fetchPypi;
   };
 
   genann = callPackage ../development/libraries/genann { };
