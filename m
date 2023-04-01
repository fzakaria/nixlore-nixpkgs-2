From: "Aroun Olorin" <zahrun@murena.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] makeWrapper
Date: Sat, 01 Apr 2023 05:00:42 +0000
Message-ID: <224169.patch.12ba04a632fd@nixpkgs.nixlore.dev>
In-Reply-To: <224169@nixpkgs.nixlore.dev>
References: <224169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224169/commits/12ba04a632fd29dfee755cc72a26a7fc6847ddd8
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/anylogic/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/logic/anylogic/default.nix b/pkgs/applications/science/logic/anylogic/default.nix
index 8b8694643494..f01449c26e96 100644
--- a/pkgs/applications/science/logic/anylogic/default.nix
+++ b/pkgs/applications/science/logic/anylogic/default.nix
@@ -5,6 +5,7 @@
 , steam-run
 , makeDesktopItem
 , copyDesktopItems
+, makeWrapper
 ,
 }:
 stdenv.mkDerivation rec {
@@ -16,7 +17,7 @@ stdenv.mkDerivation rec {
     sha256 = "0n372fq6q1pr0y3qxwdf5xxx9phmlyrjjgji861qilrqdg4cmzcp";
   };
 
-  nativeBuildInputs = [ copyDesktopItems ];
+  nativeBuildInputs = [ copyDesktopItems makeWrapper ];
   buildInputs = [ steam-run ];
 
   dontUnpack = true;
@@ -36,10 +37,7 @@ stdenv.mkDerivation rec {
     ln -s $out/opt/anylogic/icon.xpm $out/share/icons/anylogic-ple.xpm
 
     mkdir -p $out/bin
-    cat > $out/bin/anylogic <<EOF
-    #! $SHELL -e
-    exec ${steam-run}/bin/steam-run $out/opt/anylogic/anylogic
-    EOF
+    makeWrapper "${steam-run}/bin/steam-run" "$out/bin/anylogic" --add-flags "$out/opt/anylogic/anylogic"
     chmod +x $out/bin/anylogic
 
     runHook postInstall
