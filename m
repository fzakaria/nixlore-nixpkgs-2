From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] numix-icon-theme: add update script
Date: Tue, 16 Aug 2022 17:31:49 +0000
Message-ID: <187004.patch.973a3f50990a@nixpkgs.nixlore.dev>
In-Reply-To: <187004@nixpkgs.nixlore.dev>
References: <187004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187004/commits/973a3f50990a890bfa30e447efc5202e779c7acf
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/numix-icon-theme/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/data/icons/numix-icon-theme/default.nix b/pkgs/data/icons/numix-icon-theme/default.nix
index e385e5f8efa4..81a62c1608bb 100644
--- a/pkgs/data/icons/numix-icon-theme/default.nix
+++ b/pkgs/data/icons/numix-icon-theme/default.nix
@@ -4,6 +4,7 @@
 , gtk3
 , gnome-icon-theme
 , hicolor-icon-theme
+, gitUpdater
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -41,6 +42,8 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = gitUpdater { inherit pname version; };
+
   meta = with lib; {
     description = "Numix icon theme";
     homepage = "https://numixproject.github.io";
