From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fira: Fix permissions of installed files
Date: Tue, 23 May 2023 19:19:30 +0000
Message-ID: <233665.patch.5f224f1eccf4@nixpkgs.nixlore.dev>
In-Reply-To: <233665@nixpkgs.nixlore.dev>
References: <233665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233665/commits/5f224f1eccf488079ff367ed846ebe09832af7ed
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need for the executable permissions on fonts.

(cherry picked from commit af0a2a03a09ee580c47ecb9c0e9aaac41050f044)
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
