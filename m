From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wrapGAppsHook: don't add superfluous inputs
Date: Sun, 23 Apr 2023 15:17:35 +0000
Message-ID: <227825.patch.3fbd18e099f2@nixpkgs.nixlore.dev>
In-Reply-To: <227825@nixpkgs.nixlore.dev>
References: <227825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227825/commits/3fbd18e099f2f619ac3240c803bb0c0264479d3d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted in the comments, there's no reason for wrapGAppsHook to
propagate gtk3 at all, or librsvg as a native build input.  This also
means we can get rid of wrapGAppsHook4, as it's now identical to
wrapGAppsHook.

It's finally time to do this, because I noticed the extra gtk build
input was breaking cross compilation of gcr_4.
---
 .../setup-hooks/wrap-gapps-hook/default.nix              | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix b/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
index 3c5199be3132..0cd457ad2abd 100644
--- a/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
+++ b/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
@@ -17,24 +17,15 @@ makeSetupHook {
   propagatedBuildInputs = [
     # We use the wrapProgram function.
     makeWrapper
-  ] ++ lib.optionals isGraphical [
-    # TODO: remove this, packages should depend on GTK explicitly.
-    gtk3
-
-    librsvg
   ];
 
   # depsTargetTargetPropagated will essentially be buildInputs when wrapGAppsHook is placed into nativeBuildInputs
-  # the librsvg and gtk3 above should be removed but kept to not break anything that implicitly depended on its binaries
   depsTargetTargetPropagated = assert (lib.assertMsg (!targetPackages ? raw) "wrapGAppsHook must be in nativeBuildInputs"); lib.optionals isGraphical [
     # librsvg provides a module for gdk-pixbuf to allow rendering
     # SVG icons. Most icon themes are SVG-based and so are some
     # graphics in GTK (e.g. cross for closing window in window title bar)
     # so it is pretty much required for applications using GTK.
     librsvg
-
-    # TODO: remove this, packages should depend on GTK explicitly.
-    gtk3
   ] ++ lib.optionals (!stdenv.isDarwin) [
     # It is highly probable that a program will use GSettings,
     # at minimum through GTK file chooser dialogue.
