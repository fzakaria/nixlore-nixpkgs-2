From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] folly: remove -faligned-new workarounds
Date: Wed, 30 Sep 2020 00:43:07 +0000
Message-ID: <99133.patch.db14c1a78609@nixpkgs.nixlore.dev>
In-Reply-To: <99133@nixpkgs.nixlore.dev>
References: <99133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99133/commits/db14c1a7860966b40cdb11cd4d851ec87f8e607c
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/folly/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/folly/default.nix b/pkgs/development/libraries/folly/default.nix
index c4349a75977c..bc5d0eee40ea 100644
--- a/pkgs/development/libraries/folly/default.nix
+++ b/pkgs/development/libraries/folly/default.nix
@@ -50,8 +50,7 @@ stdenv.mkDerivation (rec {
     fmt
   ];
 
-  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ]
-               ++ stdenv.lib.optionals stdenv.cc.isClang [ "-DCOMPILER_HAS_F_ALIGNED_NEW=OFF" ];
+  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];
 
   enableParallelBuilding = true;
 
@@ -64,6 +63,5 @@ stdenv.mkDerivation (rec {
     maintainers = with maintainers; [ abbradar pierreis ];
   };
 } // stdenv.lib.optionalAttrs stdenv.isDarwin {
-  CXXFLAGS = "-faligned-allocation";
   LDFLAGS = "-ljemalloc";
 })
