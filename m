From: "Potato Hatsue" <1793913507@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fcitx5-with-addons: symlink .desktop to autostart
Date: Sun, 17 Jan 2021 17:10:16 +0000
Message-ID: <109649.patch.9e58c856a0f7@nixpkgs.nixlore.dev>
In-Reply-To: <109649@nixpkgs.nixlore.dev>
References: <109649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109649/commits/9e58c856a0f73529bef7b0c260c9c3290b02b85a
X-GitHub-Login: berberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/inputmethods/fcitx5/with-addons.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
index 2ee363f4fece..17501d5f3622 100644
--- a/pkgs/tools/inputmethods/fcitx5/with-addons.nix
+++ b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
@@ -19,7 +19,7 @@ symlinkJoin {
     rm $out/$autostart
     cp ${fcitx5}/$desktop $out/$desktop
     sed -i $out/$desktop -e "s|^Exec=.*|Exec=$out/bin/fcitx5|g"
-    cp $out/$desktop $out/$autostart
+    ln -s $out/$desktop $out/$autostart
   '';
 
   meta = fcitx5.meta;
