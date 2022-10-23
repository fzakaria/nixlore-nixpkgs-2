From: "guangtao" <gtrunsec@hardenedlinux.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onlyoffice-bin: fix icon location
Date: Sun, 23 Oct 2022 21:05:35 +0000
Message-ID: <197434.patch.59cf5102f01f@nixpkgs.nixlore.dev>
In-Reply-To: <197434@nixpkgs.nixlore.dev>
References: <197434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197434/commits/59cf5102f01f0f6aa368a9ba82202edca86a1845
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/onlyoffice-bin/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/office/onlyoffice-bin/default.nix b/pkgs/applications/office/onlyoffice-bin/default.nix
index e2dfb12c92f9..ba4a75ddfbaa 100644
--- a/pkgs/applications/office/onlyoffice-bin/default.nix
+++ b/pkgs/applications/office/onlyoffice-bin/default.nix
@@ -145,6 +145,13 @@ stdenv.mkDerivation rec {
     mv usr/share/* $out/share/
     mv opt/onlyoffice/desktopeditors $out/share
 
+    for f in $out/share/desktopeditors/asc-de-*.png; do
+      size=$(basename "$f" ".png" | cut -d"-" -f3)
+      res="''${size}x''${size}"
+      mkdir -pv "$out/share/icons/hicolor/$res/apps"
+      ln -s "$f" "$out/share/icons/hicolor/$res/apps/onlyoffice-desktopeditors.png"
+    done;
+
     substituteInPlace $out/bin/onlyoffice-desktopeditors \
       --replace "/opt/onlyoffice/" "$out/share/"
 
