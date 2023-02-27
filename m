From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manaplus: fix build
Date: Mon, 27 Feb 2023 21:27:31 +0000
Message-ID: <218679.patch.2caa0a8188e8@nixpkgs.nixlore.dev>
In-Reply-To: <218679@nixpkgs.nixlore.dev>
References: <218679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218679/commits/2caa0a8188e8181b2943df624b5ea4bd2870b816
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

manaplus: mark broken for Darwin
---
 pkgs/games/manaplus/default.nix | 1 +
 pkgs/top-level/all-packages.nix | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/manaplus/default.nix b/pkgs/games/manaplus/default.nix
index 09edb32ad140..1ea5231a65ea 100644
--- a/pkgs/games/manaplus/default.nix
+++ b/pkgs/games/manaplus/default.nix
@@ -28,5 +28,6 @@ stdenv.mkDerivation rec {
     description = "A free OpenSource 2D MMORPG client";
     homepage = "https://manaplus.org/";
     license = lib.licenses.gpl2;
+    broken = stdenv.isDarwin;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c858df96053..9cb377e2c468 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35503,7 +35503,7 @@ with pkgs;
 
   mari0 = callPackage ../games/mari0 { };
 
-  manaplus = callPackage ../games/manaplus { };
+  manaplus = callPackage ../games/manaplus { stdenv = gcc11Stdenv; };
 
   mars = callPackage ../games/mars { };
 
