From: "Kovacsics Robert" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nip2: Use nativeBuildInputs as needed
Date: Sun, 22 Aug 2021 15:21:55 +0000
Message-ID: <135309.patch.0317f6169219@nixpkgs.nixlore.dev>
In-Reply-To: <135309@nixpkgs.nixlore.dev>
References: <135309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135309/commits/0317f61692194ab8731e49368d8358dac101cfcb
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/graphics/nip2/default.nix | 32 +++++++++++++++-------------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/graphics/nip2/default.nix b/pkgs/tools/graphics/nip2/default.nix
index 9a281e7dcecf..4297db1c8bcd 100644
--- a/pkgs/tools/graphics/nip2/default.nix
+++ b/pkgs/tools/graphics/nip2/default.nix
@@ -24,21 +24,23 @@ stdenv.mkDerivation rec {
     sha256 = "0l7n427njif53npqn02gfjjly8y3khbrkzqxp10j5vp9h97psgiw";
   };
 
-  buildInputs =
-    [
-      pkg-config
-      glib
-      libxml2
-      flex
-      bison
-      vips
-      gtk2
-      fftw
-      gsl
-      goffice
-      libgsf
-      makeWrapper
-    ];
+  nativeBuildInputs = [
+    bison
+    flex
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    glib
+    libxml2
+    vips
+    gtk2
+    fftw
+    gsl
+    goffice
+    libgsf
+  ];
 
   postFixup = ''
     wrapProgram $out/bin/nip2 --set VIPSHOME "$out"
