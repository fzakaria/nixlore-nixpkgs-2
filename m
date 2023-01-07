From: "Artturi" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] https://github.com/NixOS/nixpkgs/pull/209417#event-8313526606
Date: Sat, 07 Jan 2023 04:58:50 +0000
Message-ID: <209418.patch.d168019a6d2a@nixpkgs.nixlore.dev>
In-Reply-To: <209418@nixpkgs.nixlore.dev>
References: <209418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209418/commits/d168019a6d2aa6d616253eaa6971639301e19878
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/qemacs/default.nix | 31 ++++++++++----------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/editors/qemacs/default.nix b/pkgs/applications/editors/qemacs/default.nix
index af04342b6d09..83ce127763b7 100644
--- a/pkgs/applications/editors/qemacs/default.nix
+++ b/pkgs/applications/editors/qemacs/default.nix
@@ -15,21 +15,6 @@ stdenv.mkDerivation rec {
     sha256 = "156z4wpj49i6j388yjird5qvrph7hz0grb4r44l4jf3q8imadyrg";
   };
 
-  configurePlatforms = [ ];  # bespoke, non-autotools configure script
-
-  postPatch = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    substituteInPlace Makefile --replace \
-      './fbftoqe $(FONTS) > $@' \
-      '${buildPackages.qemacs}/bin/fbftoqe $(FONTS) > $@'
-  '' + ''
-    substituteInPlace Makefile --replace \
-      '$(HOST_CC) $(LDFLAGS) -o $@ html2png.o $(OBJS)' \
-      '$(CC) $(LDFLAGS) -o $@ html2png.o $(OBJS)'
-    substituteInPlace Makefile --replace \
-      'install -m 755 -s' \
-      'install -m 755 -s --strip-program=${stdenv.cc.targetPrefix}strip'
-  '';
-
   buildInputs = lib.optionals enableX11 [ libpng libX11 libXext libXv ];
 
   configureFlags = [
@@ -40,10 +25,24 @@ stdenv.mkDerivation rec {
   ];
 
   makeFlags = [
+    # is actually used as BUILD_CC
     "HOST_CC=${buildPackages.stdenv.cc}/bin/cc"
-    "STRIP=${stdenv.cc.targetPrefix}strip"
+    "CC=${stdenv.cc.targetPrefix}cc"
   ];
 
+  postPatch = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    substituteInPlace Makefile --replace \
+      './fbftoqe $(FONTS) > $@' \
+      '${buildPackages.qemacs}/bin/fbftoqe $(FONTS) > $@'
+  '' + ''
+    substituteInPlace Makefile --replace \
+      '$(HOST_CC) $(LDFLAGS) -o $@ html2png.o $(OBJS)' \
+      '$(CC) $(LDFLAGS) -o $@ html2png.o $(OBJS)'
+    substituteInPlace Makefile --replace \
+      'install -m 755 -s' \
+      "install -m 755 -s --strip-program=''${STRIP}"
+  '';
+
   preInstall = ''
     mkdir -p $out/bin $out/man
   '';
