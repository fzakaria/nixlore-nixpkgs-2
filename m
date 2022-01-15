From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] skawarePackages: fix llvm build
Date: Sat, 15 Jan 2022 21:03:58 +0000
Message-ID: <155147.patch.bb8885351616@nixpkgs.nixlore.dev>
In-Reply-To: <155147@nixpkgs.nixlore.dev>
References: <155147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155147/commits/bb8885351616ccab0f399614d2365a2a0ac71583
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/skaware/build-skaware-package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/skaware/build-skaware-package.nix b/pkgs/build-support/skaware/build-skaware-package.nix
index 50d83f2ffff9..342b945dafd5 100644
--- a/pkgs/build-support/skaware/build-skaware-package.nix
+++ b/pkgs/build-support/skaware/build-skaware-package.nix
@@ -86,6 +86,8 @@ in stdenv.mkDerivation {
 
   inherit postConfigure;
 
+  makeFlags = lib.optional stdenv.cc.isClang [ "AR=${stdenv.cc.targetPrefix}ar" "RANLIB=${stdenv.cc.targetPrefix}ranlib" ];               
+
   # TODO(Profpatsch): ensure that there is always a $doc output!
   postInstall = ''
     echo "Cleaning & moving common files"
