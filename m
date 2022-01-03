From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinta: 1.7.1 -> 2.0
Date: Mon, 03 Jan 2022 19:52:33 +0000
Message-ID: <153364.c1004319097@nixpkgs.nixlore.dev>
In-Reply-To: <153364@nixpkgs.nixlore.dev>
References: <153364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153364#issuecomment-1004319097
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! This looks a lot cleaner than before :)

> This does causes some small issues. For example, there is no documentation since this is build using autoreconf + intltool + pkg-config. There is no way to build just documentation using this build system AFAIK. Shouldn't be too much of an issue considering that we didn't have documentation before.

That does seem like it could use regular `stdenv.mkDerivation` instead of `buildDotnetModule`, I hope we can build it in the future.

> BTW, I am having some issues while testing to use this package locally. When opening it I receive the following error:
> ```
> Pinta: GLib.GException: Icon 'tool-move' not present in theme Arc
> ```

Same here.

> And after trying to open a file I get:
> ```
> (Pinta:3132621): GLib-GIO-ERROR **: 15:18:51.003: No GSettings schemas are installed on the system
> [3]    3132621 IOT instruction (core dumped)  ./result/bin/pinta
> ```

Can confirm this issue occurs on my system as well. 

I had the same issue with `ryujinx` when packaging that, where adding `gobject-introspection` to `buildInputs` fixed it. When building it on master I get the exact same issue as this package, it seems like a regression. That fixes also doesn't seem to work for this PR.

I've found a quick workaround though, which fixes it on my system:
```diff
diff --git a/pkgs/applications/graphics/pinta/default.nix b/pkgs/applications/graphics/pinta/default.nix
index 5583fadf2e2..4d0a3e036b3 100644
--- a/pkgs/applications/graphics/pinta/default.nix
+++ b/pkgs/applications/graphics/pinta/default.nix
@@ -50,6 +50,12 @@ buildDotnetModule rec {
     })
   ];

+  preInstall = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}"
+    )
+  '';
+
   postInstall = ''
     # Rename the binary
     mv $out/bin/Pinta $out/bin/pinta
```

> * I can load a file directly via CLI, e.g. pinta ~/filename.png, however while the image opens (I can see the layers), the image itself doesn't show and I can't edit it
> * Missing Adjustments and Effects in menus


This is the same with the file picker. The issue below occurs for me as well.
