From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qogir-theme: add update script
Date: Sun, 01 May 2022 12:51:41 +0000
Message-ID: <171132.patch.cc6a56e27abb@nixpkgs.nixlore.dev>
In-Reply-To: <171132@nixpkgs.nixlore.dev>
References: <171132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171132/commits/cc6a56e27abb1066be5a78e51e5808ffdd0a8a6b
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/qogir/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/data/themes/qogir/default.nix b/pkgs/data/themes/qogir/default.nix
index e3e3b6e485b8..c8b3cf20d083 100644
--- a/pkgs/data/themes/qogir/default.nix
+++ b/pkgs/data/themes/qogir/default.nix
@@ -7,6 +7,7 @@
 , librsvg
 , sassc
 , which
+, gitUpdater
 }:
 
 stdenv.mkDerivation rec {
@@ -44,6 +45,8 @@ stdenv.mkDerivation rec {
     rm $out/share/themes/*/{AUTHORS,COPYING}
   '';
 
+  passthru.updateScript = gitUpdater {inherit pname version; };
+
   meta = with lib; {
     description = "Flat Design theme for GTK based desktop environments";
     homepage = "https://vinceliuice.github.io/Qogir-theme";
