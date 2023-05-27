From: "rewine" <lhongxu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmarkdowntextedit: unstable-2022-08-24 -> unstable-2023-04-02
Date: Sat, 27 May 2023 14:53:00 +0000
Message-ID: <234445.patch.bb26b9d60677@nixpkgs.nixlore.dev>
In-Reply-To: <234445@nixpkgs.nixlore.dev>
References: <234445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234445/commits/bb26b9d60677e992a7bf29a98b398ead55e0bbe8
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qmarkdowntextedit/default.nix           | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/qmarkdowntextedit/default.nix b/pkgs/development/libraries/qmarkdowntextedit/default.nix
index 23241502d183..f3ac9693807b 100644
--- a/pkgs/development/libraries/qmarkdowntextedit/default.nix
+++ b/pkgs/development/libraries/qmarkdowntextedit/default.nix
@@ -2,21 +2,22 @@
 , stdenv
 , fetchFromGitHub
 , qmake
-, wrapQtAppsHook
 }:
 
 stdenv.mkDerivation rec {
   pname = "qmarkdowntextedit";
-  version = "unstable-2022-08-24";
+  version = "unstable-2023-04-02";
 
   src = fetchFromGitHub {
     owner = "pbek";
     repo = pname;
-    rev = "f7ddc0d520407405b9b132ca239f4a927e3025e6";
-    sha256 = "sha256-TEb2w48MZ8U1INVvUiS1XohdvnVLBCTba31AwATd/oE=";
+    rev = "a23cc53e7e40e9dcfd0f815b2b3b6a5dc7304405";
+    hash = "sha256-EYBX2SJa8o4R/zEjSFbmFxhLI726WY21XmCkWIqPeFc=";
   };
 
-  nativeBuildInputs = [ qmake wrapQtAppsHook ];
+  nativeBuildInputs = [ qmake ];
+
+  dontWrapQtApps = true;
 
   qmakeFlags = [
     "qmarkdowntextedit-lib.pro"
