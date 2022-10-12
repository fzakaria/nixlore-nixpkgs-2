From: "Evangelos Paterakis" <evan@geopjr.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] feat: use release mode only on the compiler and not the specs
Date: Wed, 12 Oct 2022 01:08:58 +0000
Message-ID: <195606.patch.5564346d68f6@nixpkgs.nixlore.dev>
In-Reply-To: <195606@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606/commits/5564346d68f6696e18dab41cf3546325e7b4647a
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 4fac18debfc9..c1d6b5bf83ad 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -87,7 +87,7 @@ let
     , binary
     , doCheck ? true
     , extraBuildInputs ? [ ]
-    , buildFlags ? [ "all" "docs" ]
+    , buildFlags ? [ "all" "docs" "release=1"]
     }:
     lib.fix (compiler: stdenv.mkDerivation {
       pname = "crystal";
@@ -165,7 +165,6 @@ let
 
       makeFlags = [
         "CRYSTAL_CONFIG_VERSION=${version}"
-        "release=1"
         "progress=1"
       ];
 
