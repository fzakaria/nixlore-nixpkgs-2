From: "Vanilla" <neko@hydev.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zulu: fix build on darwin
Date: Mon, 23 Aug 2021 10:11:48 +0000
Message-ID: <135429.patch.381e0dfb09f5@nixpkgs.nixlore.dev>
In-Reply-To: <135429@nixpkgs.nixlore.dev>
References: <135429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135429/commits/381e0dfb09f5f3c32e4488fc63a936087b96ead6
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zulu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/zulu/default.nix b/pkgs/development/compilers/zulu/default.nix
index 9a5dc9f26e66..23221f8cd28d 100644
--- a/pkgs/development/compilers/zulu/default.nix
+++ b/pkgs/development/compilers/zulu/default.nix
@@ -71,10 +71,10 @@ in stdenv.mkDerivation {
   installPhase = ''
     mkdir -p $out
     cp -r ./* "$out/"
-
+  '' + lib.optionalString stdenv.isLinux ''
     # jni.h expects jni_md.h to be in the header search path.
     ln -s $out/include/linux/*_md.h $out/include/
-
+  '' + ''
     mkdir -p $out/nix-support
     printWords ${setJavaClassPath} > $out/nix-support/propagated-build-inputs
 
