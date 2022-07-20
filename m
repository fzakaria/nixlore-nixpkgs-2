From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] xfce.catfish: fetch from gitlab
Date: Wed, 20 Jul 2022 19:56:07 +0000
Message-ID: <182252.patch.ced16415c12a@nixpkgs.nixlore.dev>
In-Reply-To: <182252@nixpkgs.nixlore.dev>
References: <182252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182252/commits/ced16415c12a00fa865f2e85cd6ee3668ab2e0fd
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/applications/catfish/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/catfish/default.nix b/pkgs/desktops/xfce/applications/catfish/default.nix
index 737c529a286b..106340140469 100644
--- a/pkgs/desktops/xfce/applications/catfish/default.nix
+++ b/pkgs/desktops/xfce/applications/catfish/default.nix
@@ -1,5 +1,5 @@
 { lib
-, fetchurl
+, fetchFromGitLab
 , file
 , which
 , intltool
@@ -17,9 +17,12 @@ python3Packages.buildPythonApplication rec {
   pname = "catfish";
   version = "4.16.3";
 
-  src = fetchurl {
-    url = "https://archive.xfce.org/src/apps/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-6amaYtEJgTkVCN1D88v6LVCmm9a30e7vfTC6TGc9z9o=";
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = pname;
+    rev = "${pname}-${version}";
+    sha256 = "sha256-jAAMZbhviKvSvhaDCva7t0oEDutY+K2vaCPz0B5OoUs=";
   };
 
   nativeBuildInputs = [
