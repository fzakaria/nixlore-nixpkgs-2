From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] cosmopolitan: unclutter output
Date: Tue, 29 Mar 2022 16:09:09 +0000
Message-ID: <166277.patch.89604525d7aa@nixpkgs.nixlore.dev>
In-Reply-To: <166277@nixpkgs.nixlore.dev>
References: <166277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166277/commits/89604525d7aafa64f66769d7d05990dc5b31a56a
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cosmopolitan/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/libraries/cosmopolitan/default.nix b/pkgs/development/libraries/cosmopolitan/default.nix
index 1412f3dd6164..f902f3cfcd9e 100644
--- a/pkgs/development/libraries/cosmopolitan/default.nix
+++ b/pkgs/development/libraries/cosmopolitan/default.nix
@@ -28,12 +28,6 @@ stdenv.mkDerivation rec {
     mkdir -p $out/{include,lib}
     install o/cosmopolitan.h $out/include
     install o/cosmopolitan.a o/libc/crt/crt.o o/ape/ape.{o,lds} $out/lib
-
-    pushd o
-    find -iname "*.com" -type f -exec install -D {} $out/{} \;
-    popd
-    find -iname "*.h" -type f -exec install -m644 -D {} $out/include/{} \;
-    find -iname "*.inc" -type f -exec install -m644 -D {} $out/include/{} \;
     runHook postInstall
   '';
 
