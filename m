From: "Robert Sand" <robert@pepzi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Add dontStrip=true to get working binary, fix paths
Date: Wed, 19 Apr 2023 21:56:27 +0000
Message-ID: <227147.patch.487cf9594446@nixpkgs.nixlore.dev>
In-Reply-To: <227147@nixpkgs.nixlore.dev>
References: <227147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227147/commits/487cf95944468301ccfdf27663d07bb10141d327
X-GitHub-Login: pepzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../remote/remote-utilities-viewer/default.nix    | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/remote/remote-utilities-viewer/default.nix b/pkgs/applications/networking/remote/remote-utilities-viewer/default.nix
index 78d8cf7d459f..a6d7c667709a 100644
--- a/pkgs/applications/networking/remote/remote-utilities-viewer/default.nix
+++ b/pkgs/applications/networking/remote/remote-utilities-viewer/default.nix
@@ -17,15 +17,18 @@ stdenv.mkDerivation rec {
 
   unpackCmd = "dpkg-deb -x $src .";
 
+  dontStrip = true;
   dontConfigure = true;
   dontBuild = true;
 
   installPhase = ''
-    cp -R usr/share $out/
-    cp -R usr/bin $out/
+    mkdir -p $out/bin/
+    mv usr/share $out
+    mv usr/bin $out
+    rmdir usr
     # fix the path in the desktop file
     substituteInPlace \
-      $out/applications/r-viewer.desktop \
+      $out/share/applications/r-viewer.desktop \
       --replace /usr/ $out/
   '';
 
@@ -41,8 +44,7 @@ stdenv.mkDerivation rec {
       xorg.xcbutilrenderutil
       libxkbcommon
       libglvnd
-      stdenv.cc.cc.lib 
-    ];
+    ] + ":${stdenv.cc.cc.lib}/lib64";
   in ''
     patchelf \
       --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
@@ -55,8 +57,7 @@ stdenv.mkDerivation rec {
     description = "Remote Utilities Viewer for Linux";
     license = licenses.unfree;
     platforms = platforms.linux;
-    maintainers = [ ];
+    maintainers = [ pepzi ];
   };
 }
- 
 
