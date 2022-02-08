From: =?utf-8?q?Marek_Pa=C5=9Bnikowski?= <mail@marekpasnikowski.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] attempt to fix removed glibmm
Date: Tue, 08 Feb 2022 18:37:05 +0000
Message-ID: <158684.patch.93db116285a0@nixpkgs.nixlore.dev>
In-Reply-To: <158684@nixpkgs.nixlore.dev>
References: <158684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158684/commits/93db116285a099aadd2b73c8c7f399f27fb77d99
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removal of glibmm caused an unexpected call. Hopefully, hiding the substituteInPlace (which I was told was no longer needed) fixes it.

(cherry picked from commit 49d186868ee703bbf43f23b768c6bf5a851cfc5c)
---
 pkgs/applications/audio/easyeffects/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/easyeffects/default.nix b/pkgs/applications/audio/easyeffects/default.nix
index 6f7ded8c2020..97761d903155 100644
--- a/pkgs/applications/audio/easyeffects/default.nix
+++ b/pkgs/applications/audio/easyeffects/default.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation rec {
     chmod +x meson_post_install.py
     patchShebangs meson_post_install.py
     # https://github.com/wwmm/easyeffects/pull/1205
-    substituteInPlace meson_post_install.py --replace "gtk-update-icon-cache" "gtk4-update-icon-cache"
+    # substituteInPlace meson_post_install.py --replace "gtk-update-icon-cache" "gtk4-update-icon-cache"
   '';
 
   preFixup =
