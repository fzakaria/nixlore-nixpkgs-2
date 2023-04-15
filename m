From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk4: fix FileChooserDialog with language bindings that uses dlopen
Date: Sat, 15 Apr 2023 07:49:05 +0000
Message-ID: <226239.patch.02ace9bb9da8@nixpkgs.nixlore.dev>
In-Reply-To: <226239@nixpkgs.nixlore.dev>
References: <226239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226239/commits/02ace9bb9da894843600d8621c658a292ad4096d
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://discourse.gnome.org/t/strange-filechooserdialog-behaviour-in-gtk-4-10/14435

Fixes https://github.com/NixOS/nixpkgs/pull/226138#issuecomment-1509615369
---
 pkgs/development/libraries/gtk/4.x.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index d90abc0068dd..d42f85161ef4 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -2,6 +2,7 @@
 , stdenv
 , substituteAll
 , fetchurl
+, fetchpatch
 , pkg-config
 , gettext
 , graphene
@@ -81,6 +82,11 @@ stdenv.mkDerivation rec {
   patches = [
     # https://github.com/NixOS/nixpkgs/pull/218143#issuecomment-1501059486
     ./patches/4.0-fix-darwin-build.patch
+    # https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/5696
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gtk/-/commit/b2e8158c7a33e76c783fddb3d4f12c34f80b7646.patch";
+      hash = "sha256-NevtfxZuy34gm6+3Ony4OUmpl6IQTA515e3wDrCG6Do=";
+    })
   ];
 
   depsBuildBuild = [
