From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] par: fix build
Date: Wed, 30 Dec 2020 11:48:33 +0000
Message-ID: <107961.patch.11033cbb6b88@nixpkgs.nixlore.dev>
In-Reply-To: <107961@nixpkgs.nixlore.dev>
References: <107961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107961/commits/11033cbb6b88c379668efc87eb2e48ed99459eba
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/par/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/text/par/default.nix b/pkgs/tools/text/par/default.nix
index d988b2bbbf55..b9a0bf5e2e51 100644
--- a/pkgs/tools/text/par/default.nix
+++ b/pkgs/tools/text/par/default.nix
@@ -20,9 +20,7 @@ stdenv.mkDerivation {
 
   makefile = "protoMakefile";
   preBuild = ''
-    makeFlagsArray=+( CC="${stdenv.cc.targetPrefix}cc -c" \
-                      LINK1=${stdenv.cc.targetPrefix}cc   \
-                    )
+    makeFlagsArray+=(CC="${stdenv.cc.targetPrefix}cc -c" LINK1=${stdenv.cc.targetPrefix}cc)
   '';
 
   installPhase = ''
