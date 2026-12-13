From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gsmartcontrol: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:08:58 +0000
Message-ID: <601771.patch.99ca6c30cd3c@nixpkgs.nixlore.dev>
In-Reply-To: <601771@nixpkgs.nixlore.dev>
References: <601771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601771/commits/99ca6c30cd3c4816d565861297b12f25a44bb213
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsmartcontrol/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gs/gsmartcontrol/package.nix b/pkgs/by-name/gs/gsmartcontrol/package.nix
index cbb3dde6c8a6..6cab73c74fa2 100644
--- a/pkgs/by-name/gs/gsmartcontrol/package.nix
+++ b/pkgs/by-name/gs/gsmartcontrol/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   smartmontools,
   adwaita-icon-theme,
   cmake,
@@ -31,6 +32,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "@CMAKE_INSTALL_FULL_BINDIR@/" ""
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -38,6 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of gsmartcontrol-root
     gtkmm3
     adwaita-icon-theme
   ];
