From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hedgedoc: fix installation procedure
Date: Sat, 23 Jul 2022 16:58:05 +0000
Message-ID: <182607.patch.ba2fe3dc3412@nixpkgs.nixlore.dev>
In-Reply-To: <182607@nixpkgs.nixlore.dev>
References: <182607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182607/commits/ba2fe3dc341218cae3de90b383c92ea89526f0fd
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/hedgedoc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
index 92f1713372ff..395b81fece59 100644
--- a/pkgs/servers/web-apps/hedgedoc/default.nix
+++ b/pkgs/servers/web-apps/hedgedoc/default.nix
@@ -73,7 +73,7 @@ mkYarnPackage rec {
 
     pushd node_modules/sqlite3
     export CPPFLAGS="-I${nodejs}/include/node"
-    npm run install --build-from-source --nodedir=${nodejs}/include/node
+    yarn install --frozen-lockfile
     popd
 
     pushd node_modules/esbuild
@@ -81,7 +81,7 @@ mkYarnPackage rec {
     ln -s ${lib.getBin esbuild-hedgedoc}/bin/esbuild bin/
     popd
 
-    npm run build
+    yarn build
 
     patchShebangs bin/*
 
