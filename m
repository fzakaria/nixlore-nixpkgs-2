From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] burpsuite: remove version number from run script
Date: Mon, 30 Jan 2023 22:23:30 +0000
Message-ID: <213661.patch.8ff56b14668b@nixpkgs.nixlore.dev>
In-Reply-To: <213661@nixpkgs.nixlore.dev>
References: <213661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213661/commits/8ff56b14668bcfabb308bacddfb0ad3254c922af
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the switch to buildFHSUserEnv, the bin script was now called
burpsuite-${version}, which is uncommon. Fix this.
---
 pkgs/tools/networking/burpsuite/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/burpsuite/default.nix b/pkgs/tools/networking/burpsuite/default.nix
index 986d58ea90f4..87808b4a2233 100644
--- a/pkgs/tools/networking/burpsuite/default.nix
+++ b/pkgs/tools/networking/burpsuite/default.nix
@@ -11,6 +11,7 @@ let
     sha256 = "2e354c2aadc58267bc282dde462d20b3aca7108077eb141d49f89a16172763cf";
   };
 
+  name = "burpsuite-${version}";
   description = "An integrated platform for performing security testing of web applications";
   desktopItem = makeDesktopItem rec {
     name = "burpsuite";
@@ -23,7 +24,7 @@ let
 
 in
 buildFHSUserEnv {
-  name = "burpsuite-${version}";
+  inherit name;
 
   runScript = "${jdk}/bin/java -jar ${src}";
 
@@ -53,6 +54,7 @@ buildFHSUserEnv {
   ];
 
   extraInstallCommands = ''
+    mv "$out/bin/${name}" "$out/bin/burpsuite" # name includes the version number
     mkdir -p "$out/share/pixmaps"
     ${lib.getBin unzip}/bin/unzip -p ${src} resources/Media/icon64community.png > "$out/share/pixmaps/burpsuite.png"
     cp -r ${desktopItem}/share/applications $out/share
