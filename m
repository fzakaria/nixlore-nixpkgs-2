From: "t-spr" <tspr@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libcs50: init at 11.0.2
Date: Mon, 29 May 2023 14:16:40 +0000
Message-ID: <234804.patch.4c3e82df39cf@nixpkgs.nixlore.dev>
In-Reply-To: <234804@nixpkgs.nixlore.dev>
References: <234804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234804/commits/4c3e82df39cf68b803123eb664f19c2b088478dd
X-GitHub-Login: t-spr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcs50/default.nix | 4 +++-
 pkgs/top-level/all-packages.nix                | 4 ++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libcs50/default.nix b/pkgs/development/libraries/libcs50/default.nix
index a5c37ce281e0..59cc4feacd71 100644
--- a/pkgs/development/libraries/libcs50/default.nix
+++ b/pkgs/development/libraries/libcs50/default.nix
@@ -7,15 +7,17 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "cs50";
     repo = "libcs50";
-    rev = finalAttrs.version;
+    rev = "refs/tags/v${finalAttrs.version}";
     hash = "sha256-A4CEU5wfwykVTDIsKZnQ8co+6RwBGYGZEZxRFzQTKBI=";
   };
 
   installPhase = ''
+    runHook preInstall
     mkdir $out
     cp -R build/lib $out/lib
     cp -R build/include $out/include
     ln -sf $out/lib/libcs50.so.11.0.2 $out/lib/libcs50.so.11
+    runHook postInstall
   '';
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4729671a4ab3..a5204b83d5f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21614,6 +21614,8 @@ with pkgs;
 
   libcrossguid = callPackage ../development/libraries/libcrossguid { };
 
+  libcs50 = callPackage ../development/libraries/libcs50 { };
+
   libuchardet = callPackage ../development/libraries/libuchardet { };
 
   libchop = callPackage ../development/libraries/libchop { };
@@ -40710,6 +40712,4 @@ with pkgs;
   isolate = callPackage ../tools/security/isolate { };
 
   reindeer = callPackage ../development/tools/reindeer { };
-
-  libcs50 = callPackage ../development/libraries/libcs50 { };
 }
