From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] matrix-appservice-discord: fix build after mkYarnPackage changes
Date: Sun, 07 Nov 2021 19:58:21 +0000
Message-ID: <145004.patch.53373eb9c5a7@nixpkgs.nixlore.dev>
In-Reply-To: <145004@nixpkgs.nixlore.dev>
References: <145004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145004/commits/53373eb9c5a75f9337e69aed275bfff651b07432
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../matrix-appservice-discord/default.nix       | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/matrix-appservice-discord/default.nix b/pkgs/servers/matrix-appservice-discord/default.nix
index 5b0c8d10abb9..96e231415ddd 100644
--- a/pkgs/servers/matrix-appservice-discord/default.nix
+++ b/pkgs/servers/matrix-appservice-discord/default.nix
@@ -24,19 +24,14 @@ in mkYarnPackage rec {
   packageJSON = ./package.json;
   yarnNix = ./yarn-dependencies.nix;
 
-  pkgConfig = {
-    better-sqlite3 = {
-      buildInputs = [ python3 ];
-      postInstall = ''
-        # build native sqlite bindings
-        npm run build-release --offline --nodedir="${nodeSources}"
-     '';
-    };
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeWrapper python3 ];
 
   buildPhase = ''
+    pushd node_modules/better-sqlite3
+    # build native sqlite bindings
+    npm run build-release --offline --nodedir="${nodeSources}"
+    popd
+
     # compile TypeScript sources
     yarn --offline build
   '';
