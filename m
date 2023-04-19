From: "Troels Henriksen" <athas@sigkill.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/compilers/flix/default.nix
Date: Wed, 19 Apr 2023 09:52:45 +0000
Message-ID: <227034.patch.60eb9a470f5d@nixpkgs.nixlore.dev>
In-Reply-To: <227034@nixpkgs.nixlore.dev>
References: <227034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227034/commits/60eb9a470f5d1a2015e02496f01c1e56e315698f
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/compilers/flix/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/flix/default.nix b/pkgs/development/compilers/flix/default.nix
index e4c21664b3ce..6e95e86e420a 100644
--- a/pkgs/development/compilers/flix/default.nix
+++ b/pkgs/development/compilers/flix/default.nix
@@ -15,10 +15,12 @@ stdenvNoCC.mkDerivation rec {
 
   installPhase = ''
     runHook preInstall
-    export JAR=$out/share/java/${pname}/${pname}.jar
+
+    export JAR=$out/share/java/flix/flix.jar
     install -D $src $JAR
-    makeWrapper ${jre}/bin/java $out/bin/${pname} \
+    makeWrapper ${jre}/bin/java $out/bin/flix \
       --add-flags "-jar $JAR"
+
     runHook postInstall
   '';
 
