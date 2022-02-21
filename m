From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wxwidgets: remove unused asserts
Date: Mon, 21 Feb 2022 22:31:08 +0000
Message-ID: <161284.patch.a5eb7d85c83b@nixpkgs.nixlore.dev>
In-Reply-To: <161284@nixpkgs.nixlore.dev>
References: <161284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161284/commits/a5eb7d85c83ba9e965daa8eca1fd420d835c7cfb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wxwidgets/wxGTK28.nix | 2 --
 pkgs/development/libraries/wxwidgets/wxGTK29.nix | 1 -
 pkgs/development/libraries/wxwidgets/wxGTK31.nix | 3 ---
 3 files changed, 6 deletions(-)

diff --git a/pkgs/development/libraries/wxwidgets/wxGTK28.nix b/pkgs/development/libraries/wxwidgets/wxGTK28.nix
index bc8fc6f5b047..452d7160c633 100644
--- a/pkgs/development/libraries/wxwidgets/wxGTK28.nix
+++ b/pkgs/development/libraries/wxwidgets/wxGTK28.nix
@@ -17,8 +17,6 @@
 , withMesa ? lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms
 }:
 
-assert withMesa -> libGLU != null && libGL != null;
-
 stdenv.mkDerivation rec {
   pname = "wxGTK";
   version = "2.8.12.1";
diff --git a/pkgs/development/libraries/wxwidgets/wxGTK29.nix b/pkgs/development/libraries/wxwidgets/wxGTK29.nix
index 4a33d9263ed7..87ad752125e4 100644
--- a/pkgs/development/libraries/wxwidgets/wxGTK29.nix
+++ b/pkgs/development/libraries/wxwidgets/wxGTK29.nix
@@ -17,7 +17,6 @@
 , darwin
 }:
 
-assert withMesa -> libGLU != null && libGL != null;
 let
   inherit (darwin.stubs) setfile;
   inherit (darwin.apple_sdk.frameworks) AGL Carbon Cocoa Kernel QuickTime;
diff --git a/pkgs/development/libraries/wxwidgets/wxGTK31.nix b/pkgs/development/libraries/wxwidgets/wxGTK31.nix
index ae6f3e6a0c9e..6e84b6deffec 100644
--- a/pkgs/development/libraries/wxwidgets/wxGTK31.nix
+++ b/pkgs/development/libraries/wxwidgets/wxGTK31.nix
@@ -23,9 +23,6 @@
 , darwin
 }:
 
-assert withMesa -> libGLU != null && libGL != null;
-assert withWebKit -> webkitgtk != null;
-
 assert withGtk2 -> (!withWebKit);
 
 let
