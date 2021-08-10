From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/73] stdenv: revert gcc hack
Date: Tue, 10 Aug 2021 21:39:58 +0000
Message-ID: <133431.patch.91fa7657d180@nixpkgs.nixlore.dev>
In-Reply-To: <133431@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431/commits/91fa7657d180942da624520231754706940f23f4
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/133431#discussion_r805339569
---
 pkgs/stdenv/linux/default.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index e20ea9e16860..e5771860bce3 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -254,19 +254,6 @@ in
         '';
       });
 
-      gcc-unwrapped = self.stdenvNoCC.mkDerivation {
-        inherit (prevStage.gcc-unwrapped) name;
-        dontUnpack = true;
-        dontBuild = true;
-        installPhase = ''
-          mkdir -p $out
-          cp -ar ${prevStage.gcc-unwrapped}/* $out/
-          chmod -R a+w $out/
-          cp -a ${getLibc self}/lib/* $out/lib/
-          chmod -R a-w $out/
-        '';
-      };
-
       # This also contains the full, dynamically linked, final Glibc.
       binutils = prevStage.binutils.override {
         # Rewrap the binutils with the new glibc, so both the next
