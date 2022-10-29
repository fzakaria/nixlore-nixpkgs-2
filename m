From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yeetgif: 1.23.6 -> unstable-2021-11-20
Date: Sat, 29 Oct 2022 06:35:13 +0000
Message-ID: <198405.patch.6406679d4c99@nixpkgs.nixlore.dev>
In-Reply-To: <198405@nixpkgs.nixlore.dev>
References: <198405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198405/commits/6406679d4c992a6b0e2cabccb965f2a082a368bc
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/yeetgif/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/graphics/yeetgif/default.nix b/pkgs/applications/graphics/yeetgif/default.nix
index 84bcdee5b76e..4a8a1fe7d861 100644
--- a/pkgs/applications/graphics/yeetgif/default.nix
+++ b/pkgs/applications/graphics/yeetgif/default.nix
@@ -1,18 +1,20 @@
-{ buildGoPackage, fetchFromGitHub, lib }:
+{ lib, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "yeetgif";
-  version = "1.23.6";
-
-  goPackagePath = "github.com/sgreben/yeetgif";
+  version = "unstable-2021-11-20";
 
   src = fetchFromGitHub {
     owner = "sgreben";
     repo = pname;
-    rev = version;
-    sha256 = "05z1ylsra60bb4cvr383g9im94zsph1dgicqbv5p73qgs634ckk7";
+    rev = "5d2067b9832898c2b1ac51bf6a5f107619038270";
+    sha256 = "sha256-Z22Cs5xFYglr6yqam1DXdQVE50DBjgb+v9MHJOI7uFQ=";
   };
 
+  vendorSha256 = null;
+
+  ldflags = [ "-s" "-w" ];
+
   meta = with lib; {
     description = "gif effects CLI. single binary, no dependencies. linux, osx, windows. #1 workplace productivity booster. #yeetgif #eggplant #golang";
     homepage = "https://github.com/sgreben/yeetgif";
