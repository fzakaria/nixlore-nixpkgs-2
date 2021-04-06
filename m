From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmlint: darwin.support
Date: Tue, 06 Apr 2021 14:03:28 +0000
Message-ID: <118461.c814147032@nixpkgs.nixlore.dev>
In-Reply-To: <118461@nixpkgs.nixlore.dev>
References: <118461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118461#issuecomment-814147032
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if there's a neat way to do the libintl stuff in scons. The existing `CFLAGS` stuff for `util-linux` makes me think there is not. In similar vein, something like this appears to work:

```diff
diff --git a/pkgs/tools/misc/rmlint/default.nix b/pkgs/tools/misc/rmlint/default.nix
index 55035add919..fd0721342e4 100644
--- a/pkgs/tools/misc/rmlint/default.nix
+++ b/pkgs/tools/misc/rmlint/default.nix
@@ -7,6 +7,7 @@
 , gtksourceview3
 , json-glib
 , libelf
+, libintl
 , makeWrapper
 , pango
 , pkg-config
@@ -32,7 +33,13 @@ stdenv.mkDerivation rec {
     sha256 = "15xfkcw1bkfyf3z8kl23k3rlv702m0h7ghqxvhniynvlwbgh6j2x";
   };
 
-  CFLAGS="-I${lib.getDev util-linux}/include";
+  CFLAGS = lib.concatStringsSep " " (
+    [ "-I${lib.getDev util-linux}/include" ]
+    ++ lib.optionals (libintl != null) [ "-I${lib.getDev libintl}/include" ]
+  );
+  LDFLAGS = lib.concatStringsSep " " (
+    lib.optionals (libintl != null) [ "-L${libintl}/lib" "-lintl" ]
+  );
 
   nativeBuildInputs = [
     pkg-config
@@ -48,6 +55,7 @@ stdenv.mkDerivation rec {
     glib
     json-glib
     libelf
+    libintl
     util-linux
   ] ++ lib.optionals withGui [
     cairo
@@ -62,7 +70,6 @@ stdenv.mkDerivation rec {
   # this doesn't seem to support configureFlags, and appends $out afterwards,
   # so add the --without-gui in front of it
   prefixKey = lib.optionalString (!withGui) " --without-gui "
-    + lib.optionalString stdenv.isDarwin " --without-gettext "
     + "--prefix=";
 
   # in GUI mode, this shells out to itself, and tries to import python modules
```
