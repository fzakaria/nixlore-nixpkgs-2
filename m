From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: gobject-introspection from buildInputs to nativeBuildInputs
Date: Fri, 23 Jun 2023 09:48:09 +0000
Message-ID: <239191.rc1239617504@nixpkgs.nixlore.dev>
In-Reply-To: <239191.rc1238464808@nixpkgs.nixlore.dev>
References: <239191@nixpkgs.nixlore.dev> <239191.rc1238464808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239191#discussion_r1239617504
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
> @@ -33,10 +33,10 @@ stdenv.mkDerivation rec {
>      pkg-config
>      which # for locale detection
>      libxml2 # for xml-stripblanks
> +    gobject-introspection
>    ];
>  
>    buildInputs = [
> -    gobject-introspection

```diff
diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
index 681d6afd4ead..1b3aa41221b1 100644
--- a/pkgs/desktops/cinnamon/cjs/default.nix
+++ b/pkgs/desktops/cinnamon/cjs/default.nix
@@ -33,10 +33,13 @@ stdenv.mkDerivation rec {
     pkg-config
     which # for locale detection
     libxml2 # for xml-stripblanks
-    gobject-introspection
+    dbus
+    glib
   ];
 
+  strictDeps = true;
   buildInputs = [
+    gobject-introspection # for library
     cairo
     readline
     spidermonkey_102
```

doesn't fail, can't test cross because it fails `meson.build:261:22: ERROR: Can not run test applications in this cross environment.`
