From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] wireplumber: backport a fix for no sound in VMs
Date: Sat, 24 Sep 2022 09:45:12 +0000
Message-ID: <192742.patch.a43fcc00cf68@nixpkgs.nixlore.dev>
In-Reply-To: <192742@nixpkgs.nixlore.dev>
References: <192742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192742/commits/a43fcc00cf686b7cd7446a5a63b3e791df4ba84e
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 41c194565f48e26d3efc6d1fd1857a826253128b)
Signed-off-by: Domen Kožar <domen@dev.si>
(cherry picked from commit a75535a641e9e97f7389e66a411cc2c5a600d4f5)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 pkgs/development/libraries/pipewire/wireplumber.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/pipewire/wireplumber.nix b/pkgs/development/libraries/pipewire/wireplumber.nix
index 6600e50f25ad..14b75f770a12 100644
--- a/pkgs/development/libraries/pipewire/wireplumber.nix
+++ b/pkgs/development/libraries/pipewire/wireplumber.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitLab
+, fetchpatch
 , nix-update-script
 , # base build deps
   meson
@@ -38,6 +39,15 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-3NrzOsL0MekxMMXCFubEkazzSWFNsjUsX8n2ECcr7yY=";
   };
 
+  patches = [
+    # fix sound not working in VMs
+    # FIXME: drop in next release
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/pipewire/wireplumber/-/commit/c16e637c329bc9dda8544b18f5bd47a8d63ee253.patch";
+      sha256 = "sha256-xhhAlhOovwIjwAxXxvHRTG4GzpIPYvKQE2F4ZP1Udq8=";
+    })
+  ];
+
   nativeBuildInputs = [
     meson
     pkg-config
