From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hedgedoc-cli: fix `installPhase`, use `makeWrapper`.
Date: Thu, 28 Jul 2022 17:17:35 +0000
Message-ID: <183398.patch.15e28e03bd00@nixpkgs.nixlore.dev>
In-Reply-To: <183398@nixpkgs.nixlore.dev>
References: <183398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183398/commits/15e28e03bd00376ee822b5977e5f7b7435a1d5cd
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/hedgedoc-cli/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/admin/hedgedoc-cli/default.nix b/pkgs/tools/admin/hedgedoc-cli/default.nix
index 8f68e50ebcf8..0af64919e746 100644
--- a/pkgs/tools/admin/hedgedoc-cli/default.nix
+++ b/pkgs/tools/admin/hedgedoc-cli/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, wget, jq, curl }:
+{ lib, stdenv, fetchFromGitHub, makeWrapper, wget, jq, curl }:
 
 let
   version = "1.0";
@@ -14,15 +14,16 @@ stdenv.mkDerivation {
     sha256 = "uz+lkRRUTRr8WR295esNEbgjlZ/Em7mBk6Nx0BWLfg4=";
   };
 
-  buildInputs = [
-    wget
-    jq
-    curl
+  nativeBuildInputs = [
+    makeWrapper
   ];
 
   installPhase = ''
     runHook preInstall
-    install -Dm0755 -t $out/bin $src/bin/codimd
+    mkdir -p $out/bin
+    cp $src/bin/codimd $out/bin
+    wrapProgram $out/bin/codimd \
+      --prefix PATH : ${lib.makeBinPath [ jq wget curl ]}
     ln -s $out/bin/codimd $out/bin/hedgedoc-cli
     runHook postInstall
   '';
