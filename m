From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] parlatype: remove libreoffice build option
Date: Sat, 22 Jan 2022 18:45:54 +0000
Message-ID: <156192.patch.5276d5f62bb1@nixpkgs.nixlore.dev>
In-Reply-To: <156192@nixpkgs.nixlore.dev>
References: <156192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156192/commits/5276d5f62bb18c463d724447e9ad685b5cf85807
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build with meson 0.60.
The libreoffice extension was moved to its own repository in
https://github.com/gkarsay/parlatype/commit/14386d24e50276fb91157301f3b4ab86214288ad
so there's no need to disable it.
---
 pkgs/applications/audio/parlatype/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/audio/parlatype/default.nix b/pkgs/applications/audio/parlatype/default.nix
index 7b448cc69af7..c1bb1102bf1b 100644
--- a/pkgs/applications/audio/parlatype/default.nix
+++ b/pkgs/applications/audio/parlatype/default.nix
@@ -40,8 +40,6 @@ stdenv.mkDerivation rec {
     hicolor-icon-theme
   ];
 
-  mesonFlags = [ "-Dlibreoffice=false" ];
-
   postPatch = ''
     chmod +x data/meson_post_install.py
     patchShebangs data/meson_post_install.py
