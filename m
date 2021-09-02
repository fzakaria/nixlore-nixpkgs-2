From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: init at 0.4.0
Date: Thu, 02 Sep 2021 21:44:32 +0000
Message-ID: <126080.rc701442892@nixpkgs.nixlore.dev>
In-Reply-To: <126080.rc666289601@nixpkgs.nixlore.dev>
References: <126080@nixpkgs.nixlore.dev> <126080.rc666289601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126080#discussion_r701442892
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/clapper/default.nix b/pkgs/applications/video/clapper/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  mesonFlags = [
> +    # TODO: https://github.com/NixOS/nixpkgs/issues/36468
> +    "-Dc_args=-I${glib.dev}/include/gio-unix-2.0"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin $out/nobin

@SuperSandro2000 I tried to set `argv0` in the wrapper instead.

  Diff
```diff
diff --git a/pkgs/applications/video/clapper/default.nix b/pkgs/applications/video/clapper/default.nix
index eda4712ff55..78449b71f60 100644
--- a/pkgs/applications/video/clapper/default.nix
+++ b/pkgs/applications/video/clapper/default.nix
@@ -17,6 +17,7 @@
 , gjs
 , gtk4
 , gst_all_1
+, libsoup
 }:
 
 stdenv.mkDerivation rec {
@@ -55,6 +56,7 @@ stdenv.mkDerivation rec {
     gtk4
     wayland
     wayland-protocols
+    libsoup
   ];
 
   postPatch = ''
@@ -66,12 +68,15 @@ stdenv.mkDerivation rec {
     "-Dc_args=-I${glib.dev}/include/gio-unix-2.0"
   ];
 
-  postInstall = ''
-    mv $out/bin $out/nobin
+  dontWrapGApps = true;
+
+  postFixup = ''
     # Clapper reads argv[0] and expects its to be com.github.rafostar.Clapper.
-    # Thus, we cannot use wrapProgram: doing so would make argv[0] == .com.github.rafostar.Clapper-wrapped.
-    makeWrapper $out/nobin/com.github.rafostar.Clapper $out/bin/com.github.rafostar.Clapper \
-      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
+    for bin in $out/bin/*; do
+      wrapGApp $bin \
+        --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0" \
+        --argv0 $(basename $bin)
+    done
   '';
 
   meta = with lib; {
```
This doesn't seem to work:
```
(.com.github.rafostar.Clapper-wrapped:61082): Gtk-WARNING **: 23:40:18.528: Theme parsing error: <broken file>:1:1: Error opening file /nix/store/vyk63yz3s5vb08fr7bnalynksing7nc6-clapper-0.3.0/share/.com.github.rafostar.Clapper-wrapped/css/styles.css: No such file or directory

(.com.github.rafostar.Clapper-wrapped:61082): Gtk-ERROR **: 23:40:18.530: failed to add UI from file /nix/store/vyk63yz3s5vb08fr7bnalynksing7nc6-clapper-0.3.0/share/.com.github.rafostar.Clapper-wrapped/ui/clapper.ui: Failed to open file ?/nix/store/vyk63yz3s5vb08fr7bnalynksing7nc6-clapper-0.3.0/share/.com.github.rafostar.Clapper-wrapped/ui/clapper.ui?: No such file or directory
Trace/breakpoint trap (core dumped)
```
