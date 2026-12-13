From: "Fiona Behrens" <me@kloenk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextpnr-xilinx: passthru prjxrayDb
Date: Sun, 13 Dec 2026 17:45:56 +0000
Message-ID: <601944.patch.0e51642dcf17@nixpkgs.nixlore.dev>
In-Reply-To: <601944@nixpkgs.nixlore.dev>
References: <601944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601944/commits/0e51642dcf172e4d90258cb437eeff643f42cd30
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passthru the prjxrayDb git submodule fetch.
This submodule is also required for e.g. the fpga-as therefore export it.
---
 pkgs/by-name/ne/nextpnr-xilinx/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nextpnr-xilinx/package.nix b/pkgs/by-name/ne/nextpnr-xilinx/package.nix
index 44482a1aacbe..160bd4a5ca2e 100644
--- a/pkgs/by-name/ne/nextpnr-xilinx/package.nix
+++ b/pkgs/by-name/ne/nextpnr-xilinx/package.nix
@@ -92,8 +92,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [ "--version=branch" ];
+    };
+    inherit prjxrayDb nextpnrXilinxMeta;
   };
 
   meta = {
