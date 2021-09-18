From: "Lionello Lunesu" <lio+git@lunesu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmd: fix for #138376
Date: Sat, 18 Sep 2021 21:15:28 +0000
Message-ID: <138462.patch.b9b305b0be27@nixpkgs.nixlore.dev>
In-Reply-To: <138462@nixpkgs.nixlore.dev>
References: <138462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138462/commits/b9b305b0be276e3b0817e83c962bc087ab5acea3
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

autoPatchelfHook could not satisfy dependency ld-linux.so.2
---
 pkgs/development/compilers/dmd/binary.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dmd/binary.nix b/pkgs/development/compilers/dmd/binary.nix
index f47e447334b4..8a0a41eb9855 100644
--- a/pkgs/development/compilers/dmd/binary.nix
+++ b/pkgs/development/compilers/dmd/binary.nix
@@ -19,7 +19,8 @@ in stdenv.mkDerivation {
   dontBuild = true;
 
   nativeBuildInputs = [ autoPatchelfHook ]
-    ++ lib.optional hostPlatform.isDarwin fixDarwinDylibNames;
+    ++ lib.optional hostPlatform.isDarwin fixDarwinDylibNames
+    ++ lib.optional hostPlatform.isLinux glibc;
   propagatedBuildInputs = [ curl tzdata ] ++ lib.optional hostPlatform.isLinux glibc;
 
   installPhase = ''
