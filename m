From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] noriskclient-launcher-unwrapped: cleanup
Date: Sun, 13 Dec 2026 16:33:00 +0000
Message-ID: <601922.patch.8ff885f358f5@nixpkgs.nixlore.dev>
In-Reply-To: <601922@nixpkgs.nixlore.dev>
References: <601922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601922/commits/8ff885f358f5589bcdc2977f17d5261caf198497
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d245b50fae658c5fb53b0f9c22929e3068383eb9)
---
 .../no/noriskclient-launcher-unwrapped/package.nix   | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix b/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
index 571a6837f3b0..776d6dbbbe06 100644
--- a/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
@@ -73,17 +73,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall = ''
     desktop-file-edit \
-    --set-name "NoRiskClient Launcher" \
-    --set-comment "Launcher for NoRiskClient" \
-    --set-key="Categories" --set-value="Game" \
-    --set-key="Keywords" --set-value="nrc;minecraft;mc;" \
-    $out/share/applications/NoRisk\ Launcher.desktop
+      --set-name "NoRiskClient Launcher" \
+      --set-comment "Launcher for NoRiskClient" \
+      --set-key="Categories" --set-value="Game" \
+      --set-key="Keywords" --set-value="nrc;minecraft;mc;" \
+        $out/share/applications/NoRisk\ Launcher.desktop
   '';
 
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/NoRiskClient/noriskclient-launcher/blob/v3/changelogs/${finalAttrs.version}.txt";
+    changelog = "https://github.com/NoRiskClient/noriskclient-launcher/blob/v3/changelogs/${finalAttrs.version}.md";
     description = "Minecraft Launcher for NoRisk Client";
     homepage = "https://norisk.gg";
     license = lib.licenses.gpl3Only;
