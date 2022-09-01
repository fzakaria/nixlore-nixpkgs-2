From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/misc/mepo/default.nix
Date: Thu, 01 Sep 2022 20:26:44 +0000
Message-ID: <189345.patch.f324b84b358f@nixpkgs.nixlore.dev>
In-Reply-To: <189345@nixpkgs.nixlore.dev>
References: <189345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189345/commits/f324b84b358fe704b567e306afeee73a5594c8c3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/applications/misc/mepo/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
index 0c26dad2cad2..0f98684f9c69 100644
--- a/pkgs/applications/misc/mepo/default.nix
+++ b/pkgs/applications/misc/mepo/default.nix
@@ -44,11 +44,8 @@ in stdenv.mkDerivation rec {
   buildInputs = [
     curl SDL2 SDL2_gfx SDL2_image SDL2_ttf inconsolata-nerdfont jq ncurses
   ] ++ menuInputs
-  ++ lib.optionals geoclueSupport [
-    geoclue2
-  ] ++ lib.optionals gpsdSupport [
-    gpsd
-  ];
+    ++ lib.optional geoclueSupport geoclue2
+    ++ lib.optional gpsdSupport gpsd;
 
   patches = lib.optionals (!geoclueSupport) [
     ./dont-report-user-location-to-geoclue-without-asking.patch
