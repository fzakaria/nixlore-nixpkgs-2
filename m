From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 3.28.3 -> 3.30.1
Date: Fri, 18 Aug 2023 15:04:41 +0000
Message-ID: <224805.c1684053065@nixpkgs.nixlore.dev>
In-Reply-To: <224805@nixpkgs.nixlore.dev>
References: <224805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224805#issuecomment-1684053065
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to add `wrapQtAppsHook` in to `nativeBuildInputs` and set 

```
  qtWrapperArgs = [
    "--set QT_QPA_PLATFORM_PLUGIN_PATH ${qtbase.bin}/lib/qt-*/plugins/platforms"
  ];
```

but it didn't help. 

Full diff is here:

```
diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
index fec318fb2cc..925ae828ab7 100644
--- a/pkgs/applications/gis/qgis/unwrapped.nix
+++ b/pkgs/applications/gis/qgis/unwrapped.nix
@@ -40,11 +40,11 @@
 , zstd
 , makeWrapper
 , wrapGAppsHook
+, wrapQtAppsHook
 , substituteAll
 }:

 let
-
   py = python3.override {
     packageOverrides = self: super: {
       pyqt5 = super.pyqt5.override {
@@ -89,6 +89,17 @@ in mkDerivation rec {
     inherit py;
   };

+  nativeBuildInputs = [
+    makeWrapper
+    wrapGAppsHook
+    wrapQtAppsHook
+
+    cmake
+    flex
+    bison
+    ninja
+  ];
+
   buildInputs = [
     openssl
     proj
@@ -122,8 +133,6 @@ in mkDerivation rec {
     ++ lib.optional withWebKit qtwebkit
     ++ pythonBuildInputs;

-  nativeBuildInputs = [ makeWrapper wrapGAppsHook cmake flex bison ninja ];
-
   patches = [
     (substituteAll {
       src = ./set-pyqt-package-dirs.patch;
@@ -142,6 +151,10 @@ in mkDerivation rec {
       in "-DGRASS_PREFIX${gmajor}=${grass}/grass${gmajor}${gminor}"
     );

+  qtWrapperArgs = [
+    "--set QT_QPA_PLATFORM_PLUGIN_PATH ${qtbase.bin}/lib/qt-*/plugins/platforms"
+  ];
+
   dontWrapGApps = true; # wrapper params passed below

   postFixup = lib.optionalString withGrass ''
```

From [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#qt-runtime-dependencies):

"""
Note
wrapQtAppsHook ignores files that are non-ELF executables. This means that scripts won’t be automatically wrapped so you’ll need to manually wrap them as previously mentioned. An example of when you’d always need to do this is with Python applications that use PyQt.
"""

Above note might be exactly our case. If that's true, I am not sure which script I should wrap with `QT_QPA_PLATFORM_PLUGIN_PATH` to make it work. Any ideas ?


/cc @timlinux
