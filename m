From: "Varun Madiath" <git@madiathv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unison: Add updateScript
Date: Wed, 26 Jul 2023 16:07:00 +0000
Message-ID: <245554.patch.9686c18f5f0e@nixpkgs.nixlore.dev>
In-Reply-To: <245554@nixpkgs.nixlore.dev>
References: <245554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245554/commits/9686c18f5f0e264c5c9f571c64ca77330eb236bd
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sync/unison/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/sync/unison/default.nix b/pkgs/applications/networking/sync/unison/default.nix
index 3612892548fc..bd8a98a21a4a 100644
--- a/pkgs/applications/networking/sync/unison/default.nix
+++ b/pkgs/applications/networking/sync/unison/default.nix
@@ -11,6 +11,7 @@
 , zlib
 , enableX11 ? true
 , Cocoa
+, nix-update-script
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -65,6 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
     startupWMClass = "Unison";
   });
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     homepage = "https://www.cis.upenn.edu/~bcpierce/unison/";
     description = "Bidirectional file synchronizer";
