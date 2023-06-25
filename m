From: "Matej Cotman" <matej@matejc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lemmy-ui: write version to correct file
Date: Sun, 25 Jun 2023 04:38:30 +0000
Message-ID: <239690.patch.2ba6d6fb9445@nixpkgs.nixlore.dev>
In-Reply-To: <239690@nixpkgs.nixlore.dev>
References: <239690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239690/commits/2ba6d6fb94459db8388dc82d7e4671b7b86b805f
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/lemmy/ui.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
index 65076eaa89e4..3377b54c861f 100644
--- a/pkgs/servers/web-apps/lemmy/ui.nix
+++ b/pkgs/servers/web-apps/lemmy/ui.nix
@@ -64,6 +64,7 @@ mkYarnPackage {
     export HOME=$PWD/yarn_home
 
     ln -sf $PWD/node_modules $PWD/deps/lemmy-ui/
+    echo 'export const VERSION = "${version}";' > $PWD/deps/lemmy-ui/src/shared/version.ts
 
     yarn --offline build:prod
   '';
@@ -74,10 +75,6 @@ mkYarnPackage {
     cp -R ./node_modules $out
   '';
 
-  postInstall = ''
-    echo 'export const VERSION = "${version}";' > $out/libexec/lemmy-ui/deps/lemmy-ui/src/shared/version.ts
-  '';
-
   distPhase = "true";
 
   passthru.updateScript = ./update.sh;
