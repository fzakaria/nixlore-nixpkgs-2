From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] OSCAR: use SPDX3 license identifier
Date: Sun, 13 Feb 2022 01:51:41 +0000
Message-ID: <159715.patch.c9047b663b24@nixpkgs.nixlore.dev>
In-Reply-To: <159715@nixpkgs.nixlore.dev>
References: <159715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159715/commits/c9047b663b249665f1990bd8cfe1135fd90922d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and define eligible platforms using the proper attributes
---
 pkgs/applications/misc/OSCAR/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/OSCAR/default.nix b/pkgs/applications/misc/OSCAR/default.nix
index abb67f40b38c..9b5d2e68ad92 100644
--- a/pkgs/applications/misc/OSCAR/default.nix
+++ b/pkgs/applications/misc/OSCAR/default.nix
@@ -19,6 +19,7 @@ mkDerivation rec {
   qmakeFlags = [ "OSCAR_QT.pro" ];
 
   installPhase = ''
+    runHook preInstall
     install -d $out/bin
     install -d $out/share/OSCAR/Help
     install -d $out/share/OSCAR/Html
@@ -32,15 +33,16 @@ mkDerivation rec {
     install oscar/Translations/* $out/share/OSCAR/Translations
     install -T Building/Linux/OSCAR.png $out/share/icons/OSCAR/OSCAR.png
     install -T Building/Linux/OSCAR.desktop $out/share/applications/OSCAR.desktop
+    runHook postInstall
   '';
 
   meta = with lib; {
     homepage = "https://www.sleepfiles.com/OSCAR/";
     description = "Software for reviewing and exploring data produced by CPAP and related machines used in the treatment of sleep apnea";
-    license = licenses.gpl3;
+    license = licenses.gpl3Only;
     maintainers = [ maintainers.roconnor ];
     # Someone needs to create a suitable installPhase for Darwin and Windows.
     # See https://gitlab.com/pholy/OSCAR-code/-/tree/master/Building.
-    broken = !stdenv.hostPlatform.isLinux;
+    platforms = platforms.linux;
   };
 }
