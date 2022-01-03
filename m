From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinta: 1.7.1 -> 2.0
Date: Mon, 03 Jan 2022 22:27:09 +0000
Message-ID: <153364.c1004400573@nixpkgs.nixlore.dev>
In-Reply-To: <153364@nixpkgs.nixlore.dev>
References: <153364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153364#issuecomment-1004400573
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wrapping is expected to occur in `fixupPhase`. It does not have all variables fully populated in `installPhase` yet, which is where [`buildDotnetModule` uses them](https://github.com/NixOS/nixpkgs/blob/7db30a6749ded6d660317fbea5422c379089b8d8/pkgs/build-support/build-dotnet-module/default.nix#L246). The missing icons are because `GDK_PIXBUF_MODULE_FILE` is not yet set.

After applying this patch on cf284ab.

```patch
diff --git a/pkgs/applications/graphics/pinta/default.nix b/pkgs/applications/graphics/pinta/default.nix
index ee01a5d7a9f..d9f6b2b0027 100644
--- a/pkgs/applications/graphics/pinta/default.nix
+++ b/pkgs/applications/graphics/pinta/default.nix
@@ -70,6 +70,15 @@ buildDotnetModule rec {
     installManPage xdg/pinta.1
   '';

+  fixupPhase = ''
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

I am still getting the same missing icon error. At least this stop the file picker issue, but I still need to include https://github.com/NixOS/nixpkgs/pull/153364/files#diff-e77b2e0a14c230e5341467fce27888c5f0481c71bce22f9dbc0f0e0957378225R53-R59, otherwise this will fail again with `No GSettings schemas are installed on the system`.
