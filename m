From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Thu, 07 Jul 2022 18:43:16 +0000
Message-ID: <177538.rc916181193@nixpkgs.nixlore.dev>
In-Reply-To: <177538.patch.eb829035c938@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev> <177538.patch.eb829035c938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#discussion_r916181193
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/wrapper.nix b/pkgs/development/libraries/gobject-introspection/wrapper.nix
> @@ -7,9 +7,13 @@
>  
>  # to build, run
>  # `nix build ".#pkgsCross.aarch64-multiplatform.buildPackages.gobject-introspection"`
> -gobject-introspection-unwrapped.overrideAttrs (_previousAttrs: {
> +gobject-introspection-unwrapped.overrideAttrs (previousAttrs: {
>    pname = "gobject-introspection-wrapped";
> -  postFixup = ''
> +  depsTargetTargetPropagated = [ gobject-introspection-unwrapped ];

this will break the cross-compilation of some packages which use gnu configure(because gir will be enabled) but hopefully, many of them just need to be updated and switched over to use meson

libqrtr-glib and modemmanager is are examples 

```diff
diff --git a/pkgs/development/libraries/libqrtr-glib/default.nix b/pkgs/development/libraries/libqrtr-glib/default.nix
index aefc61f1ccf..65bb67386c5 100644
--- a/pkgs/development/libraries/libqrtr-glib/default.nix
+++ b/pkgs/development/libraries/libqrtr-glib/default.nix
@@ -1,23 +1,29 @@
 { lib
 , stdenv
-, fetchurl
+, fetchFromGitLab
+, meson
+, mesonEmulatorHook
+, ninja
 , pkg-config
 , gobject-introspection
+, glib
 , gtk-doc
 , docbook-xsl-nons
 , docbook_xml_dtd_43
-, glib
 }:
 
 stdenv.mkDerivation rec {
   pname = "libqrtr-glib";
-  version = "1.0.0";
+  version = "1.2.2";
 
   outputs = [ "out" "dev" "devdoc" ];
 
-  src = fetchurl {
-    url = "https://www.freedesktop.org/software/libqmi/${pname}-${version}.tar.xz";
-    sha256 = "MNh5sq3m+PRh3vOmd3VdtcAji6v2iNXIPAOz5qvjXO4=";
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "mobile-broadband";
+    repo = "libqrtr-glib";
+    rev = version;
+    sha256 = "sha256-kHLrOXN6wgBrHqipo2KfAM5YejS0/bp7ziBSpt0s1i0=";
   };
 
   strictDeps = true;
@@ -27,11 +33,15 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
+    meson
+    ninja
     pkg-config
     gobject-introspection
     gtk-doc
     docbook-xsl-nons
     docbook_xml_dtd_43
+  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.targetPlatform) [
+    mesonEmulatorHook
   ];
 
   buildInputs = [
```
