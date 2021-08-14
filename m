From: "Tobias Fischbach" <netforce-explorer-dev@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] add proposed fixes, but preConfigure is needed as is not evaluated in configureFlags.
Date: Sat, 14 Aug 2021 19:06:30 +0000
Message-ID: <134067.patch.ed5537d12aeb@nixpkgs.nixlore.dev>
In-Reply-To: <134067@nixpkgs.nixlore.dev>
References: <134067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134067/commits/ed5537d12aeb786f0f319542ff5f56224ed17789
X-GitHub-Login: NetForceExplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/grace/default.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/graphics/grace/default.nix b/pkgs/tools/graphics/grace/default.nix
index 97acf554b4f8..8bdd0a0d5a37 100644
--- a/pkgs/tools/graphics/grace/default.nix
+++ b/pkgs/tools/graphics/grace/default.nix
@@ -43,27 +43,21 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   NIX_CFLAGS_COMPILE = [ "-Wno-format-security" ]
-    ++ lib.optionals stdenv.cc.isClang
-    [ "-Wno-implicit-function-declaration" "-O1" ];
+    ++ lib.optionals stdenv.cc.isClang [ "-Wno-implicit-function-declaration" "-O1" ];
+
+  preConfigure = ''configureFlags="$configureFlags --enable-grace-home=$out"'';
 
   configureFlags = [
     "--disable-debug"
     "--with-bundled-t1lib=yes"
   ];
 
-  preConfigure = ''
-    configureFlags="$configureFlags --enable-grace-home=$out"
-  '';
-
   meta = with lib; {
     homepage = "https://plasma-gate.weizmann.ac.il/Grace/";
-
     description = "Grace is a WYSIWYG 2D plotting tool.";
     longDescription = "Grace is a WYSIWYG 2D plotting tool for the X Window System and M*tif. Grace is a descendant of ACE/gr, also known as Xmgr, and runs on practically any version of Unix-like OS.";
-
     platforms = platforms.linux ++ platforms.darwin;
     license = licenses.gpl2Only;
-
     maintainers = with maintainers; [ netforceexplorer ];
   };
 }
