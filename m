From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] guile_2_2: use correct version of guile for cross compilation
Date: Mon, 21 Nov 2022 07:57:39 +0000
Message-ID: <202156.patch.aec0480b2064@nixpkgs.nixlore.dev>
In-Reply-To: <202156@nixpkgs.nixlore.dev>
References: <202156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202156/commits/aec0480b206405db7b55d5699d6166ca122cac04
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/guile/2.2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/guile/2.2.nix b/pkgs/development/interpreters/guile/2.2.nix
index c101f5ae3903..91cb993fae06 100644
--- a/pkgs/development/interpreters/guile/2.2.nix
+++ b/pkgs/development/interpreters/guile/2.2.nix
@@ -38,7 +38,7 @@ builder rec {
     buildPackages.stdenv.cc
   ]
   ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform)
-    pkgsBuildBuild.guile;
+    pkgsBuildBuild.guile_2_2;
   nativeBuildInputs = [
     makeWrapper
     pkg-config
