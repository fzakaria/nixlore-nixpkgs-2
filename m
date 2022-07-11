From: "Daniel Patterson" <me@danielpatterson.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runescape-launcher: add .desktop file
Date: Mon, 11 Jul 2022 14:47:09 +0000
Message-ID: <181122.patch.fce6d3c3be96@nixpkgs.nixlore.dev>
In-Reply-To: <181122@nixpkgs.nixlore.dev>
References: <181122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181122/commits/fce6d3c3be9693cbd6fa7622b2789b30105407ca
X-GitHub-Login: dpatterbee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/runescape-launcher/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/games/runescape-launcher/default.nix b/pkgs/games/runescape-launcher/default.nix
index e671e5589b82..75ed66c01e00 100644
--- a/pkgs/games/runescape-launcher/default.nix
+++ b/pkgs/games/runescape-launcher/default.nix
@@ -103,6 +103,13 @@ in
     ];
     multiPkgs = pkgs: [ libGL ];
     runScript = "runescape-launcher";
+    extraInstallCommands = ''
+      mkdir -p "$out/share/applications"
+      cp ${runescape}/share/applications/runescape-launcher.desktop "$out/share/applications"
+      cp -r ${runescape}/share/icons "$out/share/icons"
+      substituteInPlace "$out/share/applications/runescape-launcher.desktop" \
+        --replace "/usr/bin/runescape-launcher" "RuneScape"
+    '';
 
     meta = with lib; {
       description = "RuneScape Game Client (NXT) - Launcher for RuneScape 3";
