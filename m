From: "P Stark" <git@codechaos.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fira: remove Fira Mono
Date: Thu, 23 Mar 2023 12:18:49 +0000
Message-ID: <222714.patch.eed8eaa1a8f9@nixpkgs.nixlore.dev>
In-Reply-To: <222714@nixpkgs.nixlore.dev>
References: <222714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222714/commits/eed8eaa1a8f970693a2dcd64fbfcbd9b4199a9c3
X-GitHub-Login: hellerbarde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change the build commands to only copy FiraSans*.otf. Fira Mono is covered by a different derivation "fira-mono"
---
 pkgs/data/fonts/fira/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/fira/default.nix b/pkgs/data/fonts/fira/default.nix
index 89af9fb7b7c3..f1d178eb34bb 100644
--- a/pkgs/data/fonts/fira/default.nix
+++ b/pkgs/data/fonts/fira/default.nix
@@ -15,7 +15,7 @@ stdenvNoCC.mkDerivation rec {
     runHook preInstall
 
     mkdir -p $out/share/fonts/opentype
-    cp otf/*.otf $out/share/fonts/opentype
+    cp otf/FiraSans*.otf $out/share/fonts/opentype
 
     runHook postInstall
   '';
