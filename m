From: "dmo" <dmo@dmo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] bumped to version 0.1.11
Date: Fri, 14 Jul 2023 07:49:57 +0000
Message-ID: <243425.patch.91ec8c0c5404@nixpkgs.nixlore.dev>
In-Reply-To: <243425@nixpkgs.nixlore.dev>
References: <243425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243425/commits/91ec8c0c5404f6268c4f576a18e53f465f50abec
X-GitHub-Login: borg1622
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/arandr/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/X11/arandr/default.nix b/pkgs/tools/X11/arandr/default.nix
index 6c4c89e88887..15ddfb8d6d2e 100644
--- a/pkgs/tools/X11/arandr/default.nix
+++ b/pkgs/tools/X11/arandr/default.nix
@@ -1,5 +1,6 @@
 { lib
 , fetchurl
+, fetchFromGitLab
 , python3Packages
 , gobject-introspection
 , gsettings-desktop-schemas
@@ -13,11 +14,13 @@ let
 in
 buildPythonApplication rec {
   pname = "arandr";
-  version = "0.1.10";
+  version = "0.1.11";
 
-  src = fetchurl {
-    url = "https://christian.amsuess.com/tools/arandr/files/${pname}-${version}.tar.gz";
-    sha256 = "135q0llvm077jil2fr92ssw3p095m4r8jfj0lc5rr3m71n4srj6v";
+  src = fetchFromGitLab {
+    owner = "${pname}"; 
+    repo = "${pname}"; 
+    rev = "${version}";
+    sha256 = "sha256-nQtfOKAnWKsy2DmvtRGJa4+Y9uGgX41BeHpd9m4d9YA=";
   };
 
   preBuild = ''
