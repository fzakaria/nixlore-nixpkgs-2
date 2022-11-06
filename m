From: "K1aymore" <klaymorer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Indentation fix
Date: Sun, 06 Nov 2022 19:59:25 +0000
Message-ID: <199893.patch.d45a365c0dc2@nixpkgs.nixlore.dev>
In-Reply-To: <199893@nixpkgs.nixlore.dev>
References: <199893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199893/commits/d45a365c0dc273534dc37ae100315d7b34ca08b0
X-GitHub-Login: K1aymore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft-servers/derivation.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/games/minecraft-servers/derivation.nix b/pkgs/games/minecraft-servers/derivation.nix
index 4a5466f2ba52..5e153d439bbf 100644
--- a/pkgs/games/minecraft-servers/derivation.nix
+++ b/pkgs/games/minecraft-servers/derivation.nix
@@ -7,17 +7,17 @@ stdenv.mkDerivation {
 
   preferLocalBuild = true;
 
-  installPhase =''
-      mkdir -p $out/bin $out/lib/minecraft
-      cp -v $src $out/lib/minecraft/server.jar
+  installPhase = ''
+    mkdir -p $out/bin $out/lib/minecraft
+    cp -v $src $out/lib/minecraft/server.jar
 
-      cat > $out/bin/minecraft-server << EOF
-      #!/bin/sh
-      exec ${jre_headless}/bin/java \$@ -jar $out/lib/minecraft/server.jar nogui
-      EOF
+    cat > $out/bin/minecraft-server << EOF
+    #!/bin/sh
+    exec ${jre_headless}/bin/java \$@ -jar $out/lib/minecraft/server.jar nogui
+    EOF
 
-      chmod +x $out/bin/minecraft-server
-    '';
+    chmod +x $out/bin/minecraft-server
+  '';
 
   dontUnpack = true;
 
