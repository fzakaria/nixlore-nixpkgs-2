From: "mib" <mib@kanp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] slipstream: implement finalAttrs pattern
Date: Tue, 13 Jun 2023 23:17:20 +0000
Message-ID: <237651.patch.8ce763b65cdc@nixpkgs.nixlore.dev>
In-Reply-To: <237651@nixpkgs.nixlore.dev>
References: <237651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237651/commits/8ce763b65cdc2b6a23e47ebbf171fbd5bb36823d
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/slipstream/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/games/slipstream/default.nix b/pkgs/tools/games/slipstream/default.nix
index 9b8a098a6c67..e614e24a57a5 100644
--- a/pkgs/tools/games/slipstream/default.nix
+++ b/pkgs/tools/games/slipstream/default.nix
@@ -3,14 +3,14 @@ let
   settings = (buildMaven ./project-info.json).settings;
   jdk = jdk8;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "slipstream";
   version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "Vhati";
     repo = "Slipstream-Mod-Manager";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-F+o94Oh9qxVdfgwdmyOv+WZl1BjQuzhQWaVrAgScgIU=";
   };
 
@@ -21,10 +21,10 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/share/java
-    install -Dm644 target/ftl-mod-manager-${version}.jar $out/share/java
+    install -Dm644 target/ftl-mod-manager-${finalAttrs.version}.jar $out/share/java
     install -Dm644 target/modman.jar $out/share/java
 
-    makeWrapper ${wrapper} $out/bin/${pname} \
+    makeWrapper ${finalAttrs.wrapper} $out/bin/${finalAttrs.pname} \
       --suffix PATH : ${lib.makeBinPath [ jdk ]} \
       --set jar_file "$out/share/java/modman.jar"
   '';
@@ -37,4 +37,4 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2;
     maintainers = with maintainers; [ mib ];
   };
-}
+})
