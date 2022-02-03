From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rxvt-unicode-emoji: variant of rxvt-unicode with emoji support
Date: Thu, 03 Feb 2022 13:20:08 +0000
Message-ID: <157283.c1028984068@nixpkgs.nixlore.dev>
In-Reply-To: <157283@nixpkgs.nixlore.dev>
References: <157283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157283#issuecomment-1028984068
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm ok with adding the patches, but being off by default, because they were rejected upstream.

Since I don't use this feature, I won't be able to maintain the patches up to date. For this reason I'd rather fetch them from the source (that AUR repo seems to be the most up to date) than including them in Nixpkgs; unless you want to maintain them yourself.

```diff
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
index e8019ff978a..99535952e62 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
@@ -1,4 +1,6 @@
-{ lib, stdenv, fetchurl, makeDesktopItem
+{ lib, stdenv
+, fetchurl, fetchpatch
+, makeDesktopItem
 , libX11, libXt, libXft, libXrender
 , ncurses, fontconfig, freetype
 , pkg-config, gdk-pixbuf, perl
@@ -23,6 +25,17 @@ let
     genericName = pname;
     categories = "System;TerminalEmulator;";
   };
+
+  fetchFromAUR = { package, name, rev, sha256 }:
+    fetchpatch rec {
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/${name}?h=${package}&id=${rev}";
+      postFetch = ''
+        # Rewrite the filepaths for `patch -p1` compatibility
+        sed -E 's@^([+-]{3} )@\1u/@' -i "$out"
+      '';
+      inherit name sha256;
+    };
+
 in
 
 with lib;
@@ -50,8 +63,18 @@ stdenv.mkDerivation {
     # https://aur.archlinux.org/packages/rxvt-unicode-truecolor-wide-glyphs/
     # the required patches to libXft are in nixpkgs by default, see
     # ../../../servers/x11/xorg/overrides.nix
-    ./patches/enable-wide-glyphs.patch
-    ./patches/improve-font-rendering.patch
+    (fetchFromAUR {
+      name = "enable-wide-glyphs.patch";
+      package = "rxvt-unicode-truecolor-wide-glyphs";
+      rev = "d638e23ec650e2af825e74bfcac470af70391467";
+      sha256 = "1yc5anfk7m4kafgn5hfimnrk5g57qc30fhqq4v2b14q51bsj9355";
+    })
+    (fetchFromAUR {
+      name = "improve-font-rendering.patch";
+      package = "rxvt-unicode-truecolor-wide-glyphs";
+      rev = "d638e23ec650e2af825e74bfcac470af70391467";
+      sha256 = "0shzfnmqvqms1kgsfpjf4dirh57xsrv2q5vlvikiqk8w7829dzi6";
+    })
   ] else [
     ./patches/9.06-font-width.patch
   ]) ++ [
```
