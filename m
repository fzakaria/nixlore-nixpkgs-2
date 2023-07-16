From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rio: replace gitUpdater with nix-update-script
Date: Sun, 16 Jul 2023 20:04:37 +0000
Message-ID: <243852.patch.9a8b41c8cfdf@nixpkgs.nixlore.dev>
In-Reply-To: <243852@nixpkgs.nixlore.dev>
References: <243852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243852/commits/9a8b41c8cfdfdbce2bd7c9c30b855c64ff0e169e
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 pkgs/applications/terminal-emulators/rio/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/rio/default.nix b/pkgs/applications/terminal-emulators/rio/default.nix
index 937f4e03203c..9cd7c03ae2cd 100644
--- a/pkgs/applications/terminal-emulators/rio/default.nix
+++ b/pkgs/applications/terminal-emulators/rio/default.nix
@@ -1,7 +1,7 @@
 { lib
 , fetchFromGitHub
 , rustPlatform
-, gitUpdater
+, nix-update-script
 
 , autoPatchelfHook
 , pkg-config
@@ -68,9 +68,8 @@ rustPlatform.buildRustPackage rec {
   ];
 
   passthru = {
-    updateScript = gitUpdater {
-      rev-prefix = "v";
-      ignoredVersions = ".(rc|beta).*";
+    updateScript = nix-update-script {
+      extraArgs = [ "--version-regex" "v([0-9.]+)" ];
     };
   };
 
