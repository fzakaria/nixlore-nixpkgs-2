From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] put postPatch back after src
Date: Sat, 07 Jan 2023 04:52:51 +0000
Message-ID: <209417.patch.782214c515e9@nixpkgs.nixlore.dev>
In-Reply-To: <209417@nixpkgs.nixlore.dev>
References: <209417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209417/commits/782214c515e9ad7f3befa3549314092fa4e53453
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/qemacs/default.nix | 26 ++++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/editors/qemacs/default.nix b/pkgs/applications/editors/qemacs/default.nix
index 83ce127763b7..4d6bdc5ec7ac 100644
--- a/pkgs/applications/editors/qemacs/default.nix
+++ b/pkgs/applications/editors/qemacs/default.nix
@@ -15,6 +15,19 @@ stdenv.mkDerivation rec {
     sha256 = "156z4wpj49i6j388yjird5qvrph7hz0grb4r44l4jf3q8imadyrg";
   };
 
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
   buildInputs = lib.optionals enableX11 [ libpng libX11 libXext libXv ];
 
   configureFlags = [
@@ -30,19 +43,6 @@ stdenv.mkDerivation rec {
     "CC=${stdenv.cc.targetPrefix}cc"
   ];
 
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
-      "install -m 755 -s --strip-program=''${STRIP}"
-  '';
-
   preInstall = ''
     mkdir -p $out/bin $out/man
   '';
