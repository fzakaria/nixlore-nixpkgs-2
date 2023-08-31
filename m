From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pygobject: don't propagate cairo dev dependencies
Date: Thu, 31 Aug 2023 20:56:43 +0000
Message-ID: <252613.rc1312220780@nixpkgs.nixlore.dev>
In-Reply-To: <252613.rc1312206126@nixpkgs.nixlore.dev>
References: <252613@nixpkgs.nixlore.dev> <252613.rc1312206126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252613#discussion_r1312220780
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
> @@ -42,15 +42,15 @@ buildPythonPackage rec {
> [...]
>      glib
>    ] ++ lib.optionals stdenv.isDarwin [
>      ncurses
>    ];
>  
>    propagatedBuildInputs = [
>      pycairo
> -    cairo

pycairo itself should propagate  cairo
```diff
diff --git a/pkgs/applications/version-management/meld/default.nix b/pkgs/applications/version-management/meld/default.nix
index 224efe8c1ac2..ed7da735a585 100644
--- a/pkgs/applications/version-management/meld/default.nix
+++ b/pkgs/applications/version-management/meld/default.nix
@@ -45,11 +45,12 @@ python3.pkgs.buildPythonApplication rec {
     gtksourceview4
     gsettings-desktop-schemas
     gnome.adwaita-icon-theme
+    python3.pkgs.pygobject3
   ];

   propagatedBuildInputs = with python3.pkgs; [
-    pygobject3
-    pycairo
+    pygobject3.out
+    pycairo.out
   ];

   postPatch = ''
diff --git a/pkgs/development/python-modules/pycairo/default.nix b/pkgs/development/python-modules/pycairo/default.nix
index 84c64b79df06..76e3e6a2faac 100644
--- a/pkgs/development/python-modules/pycairo/default.nix
+++ b/pkgs/development/python-modules/pycairo/default.nix
@@ -32,12 +32,15 @@ buildPythonPackage rec {
     pkg-config
   ];

-  buildInputs = [
-    cairo
-  ] ++ lib.optionals (pythonOlder "3.9") [
+  buildInputs = lib.optionals (pythonOlder "3.9") [
     libxcrypt
   ];

+  propagatedBuildInputs = [
+    # the header includes cairo.h
+    cairo
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
   ];
diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
index b8337aea5621..fe70790d3c59 100644
--- a/pkgs/development/python-modules/pygobject/3.nix
+++ b/pkgs/development/python-modules/pygobject/3.nix
@@ -50,7 +50,6 @@ buildPythonPackage rec {

   propagatedBuildInputs = [
     pycairo
-    cairo
   ];

   mesonFlags = [
```

the cairo propagation in pygobject was added in https://github.com/NixOS/nixpkgs/pull/5893
