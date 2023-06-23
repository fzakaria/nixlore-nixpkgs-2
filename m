From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wgo: fixup
Date: Fri, 23 Jun 2023 19:17:35 +0000
Message-ID: <239441.patch.07f6e6e1db96@nixpkgs.nixlore.dev>
In-Reply-To: <239441@nixpkgs.nixlore.dev>
References: <239441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239441/commits/07f6e6e1db960d742509d8db3a9158aff15cfb5c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 11e85ab990f426b5b950d93430b1f5278d8bede9)
---
 pkgs/development/tools/wgo/default.nix | 15 ++++++++++-----
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/wgo/default.nix b/pkgs/development/tools/wgo/default.nix
index 3440c0f947e8..bcd8cb7a0044 100644
--- a/pkgs/development/tools/wgo/default.nix
+++ b/pkgs/development/tools/wgo/default.nix
@@ -1,8 +1,14 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
 
-buildGoModule rec {
+let
   pname = "wgo";
   version = "0.5.1";
+in
+buildGoModule {
+  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "bokwoon95";
@@ -11,7 +17,7 @@ buildGoModule rec {
     hash = "sha256-kfa3Lm2oJomhoHbtSPLylRr+BFGV/y7xqSIv3xHHg3Q=";
   };
 
-  vendorSha256 = "sha256-jxyO3MGrC+y/jJuwur/+tLIsbxGnT57ZXYzaf1lCv7A=";
+  vendorHash = "sha256-jxyO3MGrC+y/jJuwur/+tLIsbxGnT57ZXYzaf1lCv7A=";
 
   ldflags = [ "-s" "-w" ];
 
@@ -21,7 +27,6 @@ buildGoModule rec {
     description = "Live reload for Go apps";
     homepage = "https://github.com/bokwoon95/wgo";
     license = licenses.mit;
-    maintainers = with maintainers; [ bokwoon95 ];
+    maintainers = with maintainers; [ ];
   };
 }
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 321c7b353917..ba40e4b6e906 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3702,6 +3702,8 @@ with pkgs;
 
   waydroid = callPackage ../os-specific/linux/waydroid { };
 
+  wgo = callPackage ../development/tools/wgo { };
+
   wiiload = callPackage ../development/tools/wiiload { };
 
   winhelpcgi = callPackage ../development/tools/winhelpcgi {
