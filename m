From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-bamboo: init at 0.6.6
Date: Thu, 20 Aug 2020 22:57:22 +0000
Message-ID: <89176.c677946793@nixpkgs.nixlore.dev>
In-Reply-To: <89176@nixpkgs.nixlore.dev>
References: <89176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89176#issuecomment-677946793
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came up with the following diff to suggest as changes
```diff
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix
index 5992cbd7ca3..062274c99ee 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix
@@ -1,5 +1,6 @@
 { stdenv
 , fetchFromGitHub
+, fetchpatch
 , gettext
 , xorg
 , pkgconfig
@@ -20,29 +21,35 @@ stdenv.mkDerivation rec {
     sha256 = "0v7n86bpyplfx617xiwwr4kkpjy3w55aqhd6fhljz6q69hgpvcmm";
   };
 
+  patches = [
+    # Add PREFIX to makefile
+    (fetchpatch {
+      url = "https://github.com/BambooEngine/ibus-bamboo/commit/01b9214cbe479e120de3af7d18df6bf575bead2b.patch";
+      sha256 = "1j66hlz008h1pxb9gngq1mldkynlikx5nldvpk3rpdx28ak1lvz9";
+    })
+  ];
+
   nativeBuildInputs = [
     gettext
     pkgconfig
     wrapGAppsHook
     go
-    xorg.libX11
-    xorg.libXtst
   ];
 
   buildInputs = [
-    ibus
-    gtk3
+    xorg.libX11
+    xorg.xorgproto
+    xorg.libXtst
+    xorg.libXi
   ];
 
   preConfigure = ''
     export GOCACHE="$TMPDIR/go-cache"
-    sed -i 's,/usr/lib,/lib,' Makefile
-    sed -i "s,/usr,$out," bamboo.xml
   '';
 
-  installPhase = ''
-    make DESTDIR="$out" engine_dir=/share/ibus-bamboo ibus_dir=/share/ibus install
-  '';
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
 
   meta = with stdenv.lib; {
     isIbusEngine = true;
```

The main issue was the dependencies, what was in nativeBuildInputs for x11 dependencies were runtime dependencies. What is in buildinputs now is from looking at all the `#include` in source to make sure it's perfect.

The one thing I wasn't sure on was need to remove `ibus` and gtk3`. From looking at the source I don't see it need their headers, or are they needed in the wrapper somehow?
