From: "legendofmiracles" <legendofmiracles@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam-tui: adds missing runtime dependencies
Date: Wed, 12 May 2021 20:32:31 +0000
Message-ID: <122765.patch.65380bc3389f@nixpkgs.nixlore.dev>
In-Reply-To: <122765@nixpkgs.nixlore.dev>
References: <122765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122765/commits/65380bc3389f6749acdc362d3f52445bf74bc32b
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam-tui/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/steam-tui/default.nix b/pkgs/games/steam-tui/default.nix
index 219bac701dc5..968f529421d6 100644
--- a/pkgs/games/steam-tui/default.nix
+++ b/pkgs/games/steam-tui/default.nix
@@ -28,7 +28,8 @@ rustPlatform.buildRustPackage rec {
     mv $out/bin/steam-tui $out/bin/.steam-tui-unwrapped
     cat > $out/bin/steam-tui <<EOF
     #!${runtimeShell}
-    exec steam-run $out/bin/.steam-tui-unwrapped '$@'
+    export PATH=${steamcmd}/bin:\$PATH
+    exec ${steam-run-native}/bin/steam-run $out/bin/.steam-tui-unwrapped '\$@'
     EOF
     chmod +x $out/bin/steam-tui
   '';
