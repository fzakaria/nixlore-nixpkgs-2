From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] https://github.com/NixOS/nixpkgs/pull/189344#discussion_r962339016
Date: Thu, 01 Sep 2022 20:20:43 +0000
Message-ID: <189344.patch.3e2f19b8a8a2@nixpkgs.nixlore.dev>
In-Reply-To: <189344@nixpkgs.nixlore.dev>
References: <189344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189344/commits/3e2f19b8a8a2887f5882d573cacb98e47ab45dd0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mepo/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
index a141b2a72605..5eb014fe3559 100644
--- a/pkgs/applications/misc/mepo/default.nix
+++ b/pkgs/applications/misc/mepo/default.nix
@@ -39,14 +39,6 @@ in stdenv.mkDerivation rec {
     hash = "sha256-V8NdlDnj6nyC7pAPu76tMbw//5LqgPcd0jOKSsvx9ZU=";
   };
 
-  nativeBuildInputs = [ pkg-config zig makeWrapper ];
-
-  buildInputs = [
-    curl SDL2 SDL2_gfx SDL2_image SDL2_ttf inconsolata-nerdfont jq ncurses
-  ] ++ menuInputs
-    ++ lib.optional geoclueSupport geoclue2
-    ++ lib.optional gpsdSupport gpsd;
-
   patches = lib.optionals (!reportLocationToMozilla) [
     ./dont-report-user-location-to-mozilla-without-asking.patch
   ] ++ lib.optionals (!geoclueSupport) [
@@ -64,6 +56,14 @@ in stdenv.mkDerivation rec {
                 ${geoclue2}/libexec/geoclue-2.0/demos/
   '';
 
+  nativeBuildInputs = [ pkg-config zig makeWrapper ];
+
+  buildInputs = [
+    curl SDL2 SDL2_gfx SDL2_image SDL2_ttf inconsolata-nerdfont jq ncurses
+  ] ++ menuInputs
+    ++ lib.optional geoclueSupport geoclue2
+    ++ lib.optional gpsdSupport gpsd;
+
   preBuild = ''
     export HOME=$TMPDIR
   '';
