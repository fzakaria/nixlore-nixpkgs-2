From: "Kiran Ostrolenk" <kiran.ostrolenk@codethink.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nordzy-cursor-theme: 0.1.0 -> 0.6.0
Date: Fri, 18 Nov 2022 17:44:21 +0000
Message-ID: <201791.patch.9e5f105417f6@nixpkgs.nixlore.dev>
In-Reply-To: <201791@nixpkgs.nixlore.dev>
References: <201791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201791/commits/9e5f105417f69f2fa9e6fb4e656a0403dd94b17f
X-GitHub-Login: CardboardTurkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No breaking changes afaia. Includes updates to the icons as well as a
set of left handed icons.
---
 pkgs/data/icons/nordzy-cursor-theme/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/data/icons/nordzy-cursor-theme/default.nix b/pkgs/data/icons/nordzy-cursor-theme/default.nix
index ee18fe287727..435dd733ed3f 100644
--- a/pkgs/data/icons/nordzy-cursor-theme/default.nix
+++ b/pkgs/data/icons/nordzy-cursor-theme/default.nix
@@ -5,24 +5,23 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "nordzy-cursor-theme";
-  version = "0.1.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "alvatip";
     repo = "Nordzy-cursors";
     rev = "v${version}";
-    sha256 = "XabfKFyeII7Xl+ozzpPnc4xFH4B7GzCTLq4M1QPSZPw=";
+    sha256 = "sha256-q9PEEyxejRQ8UCwbqsfOCL7M70pLCOLyCx8gEFmZkWA=";
   };
 
   installPhase = ''
     mkdir -p $out/share/icons
-
-    cp -r nordzy-dark/ $out/share/icons/Nordzy-cursors
+    cp -r Nordzy-cursors/ $out/share/icons/Nordzy-cursors
     mv $out/share/icons/Nordzy-cursors/index.theme $out/share/icons/Nordzy-cursors/cursor.theme
-    mv $out/share/icons/Nordzy-cursors/Nordzy-cursors $out/share/icons/Nordzy-cursors/cursors
-    cp -r nordzy-white/ $out/share/icons/Nordzy-white-cursors
+    cp -r Nordzy-cursors-white/ $out/share/icons/Nordzy-white-cursors
     mv $out/share/icons/Nordzy-white-cursors/index.theme $out/share/icons/Nordzy-white-cursors/cursor.theme
-    mv $out/share/icons/Nordzy-white-cursors/Nordzy-white-cursors $out/share/icons/Nordzy-white-cursors/cursors
+    cp -r Nordzy-cursors-lefthand/ $out/share/icons/Nordzy-cursors-lefthand
+    mv $out/share/icons/Nordzy-cursors-lefthand/index.theme $out/share/icons/Nordzy-cursors-lefthand/cursor.theme
   '';
 
   meta = with lib; {
