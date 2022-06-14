From: "Milo Gertjejansen" <milo@milogert.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update linux sha
Date: Tue, 14 Jun 2022 15:11:48 +0000
Message-ID: <177655.patch.456e9c58d095@nixpkgs.nixlore.dev>
In-Reply-To: <177655@nixpkgs.nixlore.dev>
References: <177655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177655/commits/456e9c58d09506c8d09965757e619ae087bb79d0
X-GitHub-Login: milogert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/database/beekeeper-studio/default.nix   | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/database/beekeeper-studio/default.nix b/pkgs/development/tools/database/beekeeper-studio/default.nix
index add576b1505a..71cd79200c6c 100644
--- a/pkgs/development/tools/database/beekeeper-studio/default.nix
+++ b/pkgs/development/tools/database/beekeeper-studio/default.nix
@@ -3,18 +3,19 @@ let
   version = "3.4.3";
   appimage = callPackage ./appimage.nix {
     inherit version;
-    sha256 = "1xfr3i4gsi13wj374yr5idhgs0q71s4h33yxdr7b7xjdg2gb8lp1";
+    sha256 = "sha256-9t3fCZJeftUCEgWknGBSSdcLRhfWyspz/ArWTciqkmg=";
   };
   dmg-x86_64 = callPackage ./dmg.nix {
     inherit version;
     sha256 = "sha256-EzqVQemNVitgprN2o/0+BBPEundNACIl2Y2izAKbuEw=";
     isArm = false;
   };
-  dmg-aarch64 = callPackage ./dmg.nix {
-    inherit version;
-    sha256 = "1axki47hrxx5m0hrmjpxcya091lahqfnh2pd3zhn5dd496slq8an";
-    isArm = true;
-  };
+  # I don't have an arm64 machine, so I can't test this myself.
+  /* dmg-aarch64 = callPackage ./dmg.nix { */
+  /*   inherit version; */
+  /*   sha256 = "1axki47hrxx5m0hrmjpxcya091lahqfnh2pd3zhn5dd496slq8an"; */
+  /*   isArm = true; */
+  /* }; */
 in (
   if stdenvNoCC.isDarwin && stdenvNoCC.hostPlatform.isAarch64 then
     dmg-aarch64
@@ -34,6 +35,6 @@ in (
     platforms =
       appimage.meta.platforms
       ++ dmg-x86_64.meta.platforms
-      ++ dmg-aarch64.meta.platforms;
+      /* ++ dmg-aarch64.meta.platforms; */
   };
 })
