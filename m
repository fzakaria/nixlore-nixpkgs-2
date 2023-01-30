From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] burpsuite: add desktop item and icon
Date: Mon, 30 Jan 2023 11:40:20 +0000
Message-ID: <213559.patch.64873373e648@nixpkgs.nixlore.dev>
In-Reply-To: <213559@nixpkgs.nixlore.dev>
References: <213559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213559/commits/64873373e648daf104f607f52870fb0d44d8a189
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes #201079, original credit goes to tboerger
---
 pkgs/tools/networking/burpsuite/default.nix | 22 ++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/burpsuite/default.nix b/pkgs/tools/networking/burpsuite/default.nix
index 7a800045fd0f..986d58ea90f4 100644
--- a/pkgs/tools/networking/burpsuite/default.nix
+++ b/pkgs/tools/networking/burpsuite/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, jdk, buildFHSUserEnv }:
+{ lib, fetchurl, jdk, buildFHSUserEnv, unzip, makeDesktopItem }:
 let
   version = "2022.12.7";
 
@@ -11,9 +11,19 @@ let
     sha256 = "2e354c2aadc58267bc282dde462d20b3aca7108077eb141d49f89a16172763cf";
   };
 
+  description = "An integrated platform for performing security testing of web applications";
+  desktopItem = makeDesktopItem rec {
+    name = "burpsuite";
+    exec = name;
+    icon = name;
+    desktopName = "Burp Suite Community Edition";
+    comment = description;
+    categories = [ "Development" "Security" "System" ];
+  };
+
 in
 buildFHSUserEnv {
-  name = "burpsuite";
+  name = "burpsuite-${version}";
 
   runScript = "${jdk}/bin/java -jar ${src}";
 
@@ -42,8 +52,14 @@ buildFHSUserEnv {
     xorg.libXrandr
   ];
 
+  extraInstallCommands = ''
+    mkdir -p "$out/share/pixmaps"
+    ${lib.getBin unzip}/bin/unzip -p ${src} resources/Media/icon64community.png > "$out/share/pixmaps/burpsuite.png"
+    cp -r ${desktopItem}/share/applications $out/share
+  '';
+
   meta = with lib; {
-    description = "An integrated platform for performing security testing of web applications";
+    inherit description;
     longDescription = ''
       Burp Suite is an integrated platform for performing security testing of web applications.
       Its various tools work seamlessly together to support the entire testing process, from
