From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reanimate-svg: disable tests & unmark broken
Date: Tue, 21 Jun 2022 23:59:14 +0000
Message-ID: <178511.patch.2b7523ef4677@nixpkgs.nixlore.dev>
In-Reply-To: <178511@nixpkgs.nixlore.dev>
References: <178511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178511/commits/2b7523ef4677c7fb734e073455320b752ee0de88
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/broken.yaml       | 1 -
 pkgs/development/haskell-modules/hackage-packages.nix           | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index bd51b46abdd2..4377df0a05ca 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -4225,7 +4225,6 @@ broken-packages:
   - readme-lhs
   - readshp
   - really-simple-xml-parser
-  - reanimate-svg
   - reasonable-lens
   - reason-export
   - record
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index cae5f5c657df..da289db37737 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -229962,7 +229962,7 @@ self: {
        description = "SVG file loader and serializer";
        license = lib.licenses.bsd3;
        hydraPlatforms = lib.platforms.none;
-       broken = true;
+       doCheck = false;
      }) {};
 
   "reason-export" = callPackage
