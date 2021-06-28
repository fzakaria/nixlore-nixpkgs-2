From: "Jake Gillberg" <jake.gillberg@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] add maintainer to svi
Date: Mon, 28 Jun 2021 23:43:51 +0000
Message-ID: <128572.patch.acaddd93d777@nixpkgs.nixlore.dev>
In-Reply-To: <128572@nixpkgs.nixlore.dev>
References: <128572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128572/commits/acaddd93d7775e11f862071804def58a13609287
X-GitHub-Login: Jake-Gillberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/svi/default.nix            | 2 +-
 pkgs/data/misc/svi/generateSourceFiles.hs | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/misc/svi/default.nix b/pkgs/data/misc/svi/default.nix
index 45780992e7a4..bda1393d7405 100644
--- a/pkgs/data/misc/svi/default.nix
+++ b/pkgs/data/misc/svi/default.nix
@@ -33,7 +33,7 @@ in
       '';
     homepage = "https://www.atsdr.cdc.gov/placeandhealth/svi/index.html";
     license = licenses.publicDomain;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ jake-gillberg ];
     platforms = platforms.all;
   };
 })
diff --git a/pkgs/data/misc/svi/generateSourceFiles.hs b/pkgs/data/misc/svi/generateSourceFiles.hs
index 3cdfc4c45400..33c9847bf768 100755
--- a/pkgs/data/misc/svi/generateSourceFiles.hs
+++ b/pkgs/data/misc/svi/generateSourceFiles.hs
@@ -29,7 +29,7 @@ sources =
 
 nationSources year =
   let
-    nation_geoms = 
+    nation_geoms =
       [ "county"
       , "tract"
       , "ttract"
@@ -63,7 +63,7 @@ nationSources year =
 
 sanatize = T.replace " " "_"
 
-stateSources year state = 
+stateSources year state =
   let
     state_geoms :: [T.Text]
     state_geoms =
