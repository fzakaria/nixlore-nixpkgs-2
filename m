From: "Matt Whiteley" <mattwhiteley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] dry up installPhase with shared runHooks
Date: Wed, 30 Mar 2022 14:57:11 +0000
Message-ID: <166428.patch.6ed76cba02c5@nixpkgs.nixlore.dev>
In-Reply-To: <166428@nixpkgs.nixlore.dev>
References: <166428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166428/commits/6ed76cba02c579466d67cda632a0954444796112
X-GitHub-Login: whiteley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/zoom-us/default.nix    | 23 +++++++++++--------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index cc875edf3b83..6485c97df172 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -106,16 +106,21 @@ stdenv.mkDerivation rec {
     cpio
   ];
 
-  installPhase = if stdenv.isDarwin then ''
+  installPhase = ''
     runHook preInstall
-    mkdir -p $out/Applications/zoom.us.app
-    cp -R . $out/Applications/zoom.us.app
-    runHook postInstall
-  '' else ''
-    runHook preInstall
-    mkdir $out
-    tar -C $out -xf $src
-    mv $out/usr/* $out/
+    ${rec {
+      aarch64-darwin = ''
+        mkdir -p $out/Applications/zoom.us.app
+        cp -R . $out/Applications/zoom.us.app
+      '';
+      # darwin steps same on both architectures
+      x86_64-darwin = aarch64-darwin;
+      x86_64-linux = ''
+        mkdir $out
+        tar -C $out -xf $src
+        mv $out/usr/* $out/
+      '';
+    }.${stdenv.system}}
     runHook postInstall
   '';
 
