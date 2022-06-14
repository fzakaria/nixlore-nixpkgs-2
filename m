From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] matcha-gtk-theme: add update script
Date: Tue, 14 Jun 2022 20:35:21 +0000
Message-ID: <177676.patch.ad1a4528140a@nixpkgs.nixlore.dev>
In-Reply-To: <177676@nixpkgs.nixlore.dev>
References: <177676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177676/commits/ad1a4528140afc50fb4730ea054cf3184632c0bf
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 647c7bc2f29ac4f91fef510342e16956d33f1361)
---
 pkgs/data/themes/matcha/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/data/themes/matcha/default.nix b/pkgs/data/themes/matcha/default.nix
index 20d5a3db8719..9c5f84403181 100644
--- a/pkgs/data/themes/matcha/default.nix
+++ b/pkgs/data/themes/matcha/default.nix
@@ -4,6 +4,7 @@
 , gdk-pixbuf
 , gtk-engine-murrine
 , librsvg
+, gitUpdater
 }:
 
 stdenv.mkDerivation rec {
@@ -40,6 +41,8 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = gitUpdater {inherit pname version; };
+
   meta = with lib; {
     description = "A stylish flat Design theme for GTK based desktop environments";
     homepage = "https://vinceliuice.github.io/theme-matcha";
