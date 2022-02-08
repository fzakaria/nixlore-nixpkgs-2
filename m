From: =?utf-8?q?Marek_Pa=C5=9Bnikowski?= <mail@marekpasnikowski.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] remove substituteInPlace call
Date: Tue, 08 Feb 2022 18:37:10 +0000
Message-ID: <158684.patch.caeac19d712e@nixpkgs.nixlore.dev>
In-Reply-To: <158684@nixpkgs.nixlore.dev>
References: <158684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158684/commits/caeac19d712e6d165560624552fc1dd71cea8705
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a29f963b16e52a9c9129f5050d270fd6c3044989)
---
 pkgs/applications/audio/easyeffects/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/audio/easyeffects/default.nix b/pkgs/applications/audio/easyeffects/default.nix
index e10bcc278ed3..98d76f083b93 100644
--- a/pkgs/applications/audio/easyeffects/default.nix
+++ b/pkgs/applications/audio/easyeffects/default.nix
@@ -77,8 +77,6 @@ stdenv.mkDerivation rec {
   postPatch = ''
     chmod +x meson_post_install.py
     patchShebangs meson_post_install.py
-    # https://github.com/wwmm/easyeffects/pull/1205
-    # substituteInPlace meson_post_install.py --replace "gtk-update-icon-cache" "gtk4-update-icon-cache"
   '';
 
   preFixup =
