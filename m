From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kora-icon-theme: add update script
Date: Tue, 09 Aug 2022 16:35:24 +0000
Message-ID: <185814.patch.1c08bcf7537b@nixpkgs.nixlore.dev>
In-Reply-To: <185814@nixpkgs.nixlore.dev>
References: <185814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185814/commits/1c08bcf7537b3b2a9dda14f51e677287465d64dd
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/kora-icon-theme/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/data/icons/kora-icon-theme/default.nix b/pkgs/data/icons/kora-icon-theme/default.nix
index 2d9ab50f3e19..e148fa688dd3 100644
--- a/pkgs/data/icons/kora-icon-theme/default.nix
+++ b/pkgs/data/icons/kora-icon-theme/default.nix
@@ -5,6 +5,7 @@
 , adwaita-icon-theme
 , breeze-icons
 , hicolor-icon-theme
+, gitUpdater
 }:
 
 stdenvNoCC.mkDerivation rec  {
@@ -43,6 +44,11 @@ stdenvNoCC.mkDerivation rec  {
     runHook postInstall
   '';
 
+  passthru.updateScript = gitUpdater {
+    inherit pname version;
+    rev-prefix = "v";
+  };
+
   meta = with lib; {
     description = "An SVG icon theme in four variants";
     homepage = "https://github.com/bikass/kora";
