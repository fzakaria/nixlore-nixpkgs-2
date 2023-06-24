From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Sat, 24 Jun 2023 22:27:32 +0000
Message-ID: <239650.patch.0000bfe6bb74@nixpkgs.nixlore.dev>
In-Reply-To: <239650@nixpkgs.nixlore.dev>
References: <239650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239650/commits/0000bfe6bb744b678abc3a5a296e6cf3d7e783ad
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../language-servers/vscode-langservers-extracted/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix b/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix
index b35010affc71..5f6cf13b54d2 100644
--- a/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix
+++ b/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix
@@ -1,4 +1,5 @@
 { lib, stdenv, buildNpmPackage, fetchFromGitHub, vscodium, vscode-extensions }:
+
 buildNpmPackage rec {
   pname = "vscode-langservers-extracted";
   version = "4.7.0";
@@ -14,7 +15,6 @@ buildNpmPackage rec {
 
   buildPhase =
     let
-      inherit (vscode-extensions.dbaeumer) vscode-eslint;
       extensions =
         if stdenv.isDarwin
         then "${vscodium}/Applications/VSCodium.app/Contents/Resources/app/extensions"
@@ -29,7 +29,7 @@ buildNpmPackage rec {
         --out-dir lib/json-language-server/node/
       npx babel ${extensions}/markdown-language-features/server/dist/node \
         --out-dir lib/markdown-language-server/node/
-      cp -r ${vscode-eslint}/share/vscode/extensions/dbaeumer.vscode-eslint/server/out \
+      cp -r ${vscode-extensions.dbaeumer.vscode-eslint}/share/vscode/extensions/dbaeumer.vscode-eslint/server/out \
         lib/eslint-language-server
       mv lib/markdown-language-server/node/workerMain.js lib/markdown-language-server/node/main.js
     '';
