From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinta: 1.7.1 -> 2.0
Date: Mon, 03 Jan 2022 23:29:34 +0000
Message-ID: <153364.c1004426802@nixpkgs.nixlore.dev>
In-Reply-To: <153364@nixpkgs.nixlore.dev>
References: <153364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153364#issuecomment-1004426802
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, maybe it also needs `gtk3` and `librsvg` in `buildInputs`. Though I would expect `wrapGAppsHook` to propagate it when `strictDeps` is not enabled.

```patch
diff --git a/pkgs/applications/graphics/pinta/default.nix b/pkgs/applications/graphics/pinta/default.nix
index ee01a5d7a9f..ac6798577cf 100644
--- a/pkgs/applications/graphics/pinta/default.nix
+++ b/pkgs/applications/graphics/pinta/default.nix
@@ -4,6 +4,8 @@
 , dotnetCorePackages
 , fetchFromGitHub
 , gtk3
+, librsvg
+, gsettings-desktop-schemas
 , installShellFiles
 , makeDesktopItem
 , wrapGAppsHook
@@ -19,7 +21,9 @@ buildDotnetModule rec {
     wrapGAppsHook
   ];

-  runtimeDeps = [ gtk3 ];
+  runtimeDeps = [ gtk3 librsvg ];
+
+  buildInputs = runtimeDeps;

   dotnet-sdk = dotnetCorePackages.sdk_6_0;
   dotnet-runtime = dotnetCorePackages.runtime_6_0;
@@ -50,14 +54,6 @@ buildDotnetModule rec {
     })
   ];

-  preInstall = ''
-    # Remove once this issue is fixed
-    # https://github.com/NixOS/nixpkgs/issues/149812
-    gappsWrapperArgs+=(
-      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}"
-    )
-  '';
-
   postInstall = ''
     # Rename the binary
     mv $out/bin/Pinta $out/bin/pinta
@@ -70,6 +66,19 @@ buildDotnetModule rec {
     installManPage xdg/pinta.1
   '';

+  postFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}"
+      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}"
+    )
+    rm -rf $out/bin/pinta
+    makeWrapper "$out/lib/Pinta/Pinta" "$out/bin/pinta" \
+      --set DOTNET_ROOT "${dotnet-runtime}" \
+      --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeDeps}" \
+      "''${gappsWrapperArgs[@]}" \
+      "''${makeWrapperArgs[@]}"
+  '';
+
   meta = {
     homepage = "https://www.pinta-project.com/";
     description = "Drawing/editing program modeled after Paint.NET";
```

Same issue.

```
#! /nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash -e
export DOTNET_ROOT='/nix/store/piyv1kc67967z1yllif3jbhrac2rnahm-dotnet-runtime-6.0.0'
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH${LD_LIBRARY_PATH:+':'}'/nix/store/1igni7grm42gwyh4saj3x803mrcan9gd-gtk+3-3.24.30/lib:/nix/store/xfh4q51y03a122lvi0x3mvf62vr7060n-librsvg-2.52.3/lib'
export GIO_EXTRA_MODULES='/nix/store/1y4qcc5lxyiilc1zm562i3da16s0549z-dconf-0.40.0-lib/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
export GIO_EXTRA_MODULES='/nix/store/1y4qcc5lxyiilc1zm562i3da16s0549z-dconf-0.40.0-lib/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
export GDK_PIXBUF_MODULE_FILE='/nix/store/xfh4q51y03a122lvi0x3mvf62vr7060n-librsvg-2.52.3/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache'
export XDG_DATA_DIRS='/nix/store/1igni7grm42gwyh4saj3x803mrcan9gd-gtk+3-3.24.30/share/gsettings-schemas/gtk+3-3.24.30:/nix/store/pl5m3xy871wwvyg6pd6n36m583c4h50y-gsettings-desktop-schemas-41.0/share/gsettings-schemas/gsettings-desktop-schemas-41.0'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/340rbha01c09hqyd6246z8c37iqsp12m-Pinta-2.0/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/pl5m3xy871wwvyg6pd6n36m583c4h50y-gsettings-desktop-schemas-41.0/share/gsettings-schemas/gsettings-desktop-schemas-41.0'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/1igni7grm42gwyh4saj3x803mrcan9gd-gtk+3-3.24.30/share/gsettings-schemas/gtk+3-3.24.30'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
exec "/nix/store/340rbha01c09hqyd6246z8c37iqsp12m-Pinta-2.0/lib/Pinta/Pinta"  "$@"
```
