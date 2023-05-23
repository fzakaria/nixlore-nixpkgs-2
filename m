From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fira: Fix permissions of installed files
Date: Tue, 23 May 2023 14:01:35 +0000
Message-ID: <233622.patch.af0a2a03a09e@nixpkgs.nixlore.dev>
In-Reply-To: <233622@nixpkgs.nixlore.dev>
References: <233622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233622/commits/af0a2a03a09ee580c47ecb9c0e9aaac41050f044
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need for the executable permissions on fonts.
---
 pkgs/data/fonts/fira/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/fira/default.nix b/pkgs/data/fonts/fira/default.nix
index 89af9fb7b7c3..4b79d14dd94e 100644
--- a/pkgs/data/fonts/fira/default.nix
+++ b/pkgs/data/fonts/fira/default.nix
@@ -14,8 +14,7 @@ stdenvNoCC.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/fonts/opentype
-    cp otf/*.otf $out/share/fonts/opentype
+    install --mode=-x -Dt $out/share/fonts/opentype otf/*.otf
 
     runHook postInstall
   '';
