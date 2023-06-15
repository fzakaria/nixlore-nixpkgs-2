From: "BattleCh1cken" <BattleCh1cken@larkov.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zrythm: fix failing build in qtPreHook phase
Date: Thu, 15 Jun 2023 23:52:17 +0000
Message-ID: <238018.patch.5dc688461012@nixpkgs.nixlore.dev>
In-Reply-To: <238018@nixpkgs.nixlore.dev>
References: <238018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238018/commits/5dc6884610123ff652f9b7c77fca19e2e2532800
X-GitHub-Login: BattleCh1cken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/zrythm/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
index c3b6f37b4de8..4817f63adf73 100644
--- a/pkgs/applications/audio/zrythm/default.nix
+++ b/pkgs/applications/audio/zrythm/default.nix
@@ -85,7 +85,8 @@ let
       hash = "sha256-yfVzZV8G4AUDM8+yS9finzobpOb1PUEPgBWFhEY4nFQ=";
     };
   });
-in stdenv.mkDerivation rec {
+in
+stdenv.mkDerivation rec {
   pname = "zrythm";
   version = "1.0.0-beta.4.9.1";
 
@@ -172,6 +173,8 @@ in stdenv.mkDerivation rec {
   # Zrythm uses meson to build, but requires cmake for dependency detection.
   dontUseCmakeConfigure = true;
 
+  dontWrapQtApps = true;
+
   mesonFlags = [
     "-Db_lto=false"
     "-Dcarla=enabled"
