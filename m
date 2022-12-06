From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hugin: disallow EGL-enabled wxGTK with non-EGL-enabled GLEW
Date: Tue, 06 Dec 2022 06:39:16 +0000
Message-ID: <204741.patch.bef648d0f85a@nixpkgs.nixlore.dev>
In-Reply-To: <204741@nixpkgs.nixlore.dev>
References: <204741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204741/commits/bef648d0f85adabf8ff9ca55d2bab5adb728c2bb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hugin will segfault on startup if linked against an EGL-enabled
wxGTK and also linked against a NON-EGL-enabled GLEW.

This has been a problem for quite some time:

  https://www.mail-archive.com/hugin-bug-hunters@lists.launchpad.net/msg07856.html

  https://bbs.archlinux.org/viewtopic.php?pid=2047383#p2047383

Since nixpkgs' wxGTK is, by default, EGL-enabled, let's have hugin
link against `glew-egl`.  This commit also exposes a `passthru` for
each of `wxGTK` and `glew` advertising their EGL-ish-ness, and adds
an `assert` in `hugin/default.nix` to prevent building with
incompatible linkage.
---
 pkgs/applications/graphics/hugin/default.nix     | 4 ++++
 pkgs/development/libraries/glew/default.nix      | 2 ++
 pkgs/development/libraries/wxwidgets/wxGTK32.nix | 2 +-
 pkgs/top-level/all-packages.nix                  | 1 +
 4 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/hugin/default.nix b/pkgs/applications/graphics/hugin/default.nix
index 3e68a4b9467d..b25e25101bb4 100644
--- a/pkgs/applications/graphics/hugin/default.nix
+++ b/pkgs/applications/graphics/hugin/default.nix
@@ -34,6 +34,10 @@
 , zlib
 }:
 
+# https://www.mail-archive.com/hugin-bug-hunters@lists.launchpad.net/msg07856.html
+assert (wxGTK.passthru.withMesa or false -> glew.passthru.enableEGL)
+  || throw "When hugin is linked against an EGL-enabled wxGTK it must use an EGL-enabled glew; otherwise it will segfault on startup.";
+
 stdenv.mkDerivation rec {
   pname = "hugin";
   version = "2021.0.0";
diff --git a/pkgs/development/libraries/glew/default.nix b/pkgs/development/libraries/glew/default.nix
index 94a2d2c967b1..c2d5c851b040 100644
--- a/pkgs/development/libraries/glew/default.nix
+++ b/pkgs/development/libraries/glew/default.nix
@@ -44,6 +44,8 @@ stdenv.mkDerivation rec {
     EOF
   '';
 
+  passthru = { inherit enableEGL; };
+
   meta = with lib; {
     description = "An OpenGL extension loading library for C/C++";
     homepage = "http://glew.sourceforge.net/";
diff --git a/pkgs/development/libraries/wxwidgets/wxGTK32.nix b/pkgs/development/libraries/wxwidgets/wxGTK32.nix
index 1f4e41315453..f1509c94eb5e 100644
--- a/pkgs/development/libraries/wxwidgets/wxGTK32.nix
+++ b/pkgs/development/libraries/wxwidgets/wxGTK32.nix
@@ -135,7 +135,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   passthru = {
-    inherit compat28 compat30 unicode;
+    inherit compat28 compat30 unicode withMesa;
   };
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5c5ff93076cc..fbde05da7046 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29337,6 +29337,7 @@ with pkgs;
 
   hugin = callPackage ../applications/graphics/hugin {
     wxGTK = wxGTK32;
+    glew = glew-egl;
   };
 
   haunt = callPackage ../applications/misc/haunt { };
