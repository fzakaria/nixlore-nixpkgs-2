From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinta: 1.7.1 -> 2.0
Date: Mon, 03 Jan 2022 23:06:47 +0000
Message-ID: <153364.c1004415945@nixpkgs.nixlore.dev>
In-Reply-To: <153364@nixpkgs.nixlore.dev>
References: <153364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153364#issuecomment-1004415945
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I meant that it will not work since if you override `fixupPhase` you break all the hooks even worse.

Well, I changed to `postFixup` and got the same result.

```patch
diff --git a/pkgs/applications/graphics/pinta/default.nix b/pkgs/applications/graphics/pinta/default.nix
index ee01a5d7a9f..30a34c62be3 100644
--- a/pkgs/applications/graphics/pinta/default.nix
+++ b/pkgs/applications/graphics/pinta/default.nix
@@ -4,6 +4,7 @@
 , dotnetCorePackages
 , fetchFromGitHub
 , gtk3
+, gsettings-desktop-schemas
 , installShellFiles
 , makeDesktopItem
 , wrapGAppsHook
@@ -50,14 +51,6 @@ buildDotnetModule rec {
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
@@ -70,6 +63,19 @@ buildDotnetModule rec {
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
