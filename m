From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimpPlugins.bimp: init at 2.6
Date: Thu, 10 Mar 2022 23:26:27 +0000
Message-ID: <163031.rc824262337@nixpkgs.nixlore.dev>
In-Reply-To: <163031.patch.75669c90abd1@nixpkgs.nixlore.dev>
References: <163031@nixpkgs.nixlore.dev> <163031.patch.75669c90abd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163031#discussion_r824262337
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
> @@ -66,6 +66,36 @@ in
> [...]
> +      hash = "sha256-IJ3+/9UwxJTRo0hUdzlOndOHwso1wGv7Q4UuhbsFkco=";
> +    };
> +
> +    nativeBuildInputs = with pkgs; [ which ];
> +
> +    installPhase = ''
> +      runHook preInstall
> +      installPlugin bin/bimp

This will not install translations and stuff. I would prefer something like this:

```patch
--- a/pkgs/applications/graphics/gimp/plugins/default.nix
+++ b/pkgs/applications/graphics/gimp/plugins/default.nix
@@ -5,7 +5,7 @@
 { config, lib, pkgs }:
 
 let
-  inherit (pkgs) stdenv fetchurl pkg-config intltool glib fetchFromGitHub;
+  inherit (pkgs) stdenv fetchurl fetchpatch pkg-config intltool glib fetchFromGitHub;
 in
 
 lib.makeScope pkgs.newScope (self:
@@ -80,13 +80,22 @@ in
       hash = "sha256-IJ3+/9UwxJTRo0hUdzlOndOHwso1wGv7Q4UuhbsFkco=";
     };
 
+    patches = [
+      # Allow overriding installation path
+      # https://github.com/alessandrofrancesconi/gimp-plugin-bimp/pull/311
+      (fetchpatch {
+        url = "https://github.com/alessandrofrancesconi/gimp-plugin-bimp/commit/098edb5f70a151a3f377478fd6e0d08ed56b8ef7.patch";
+        sha256 = "2Afx9fmdn6ztbsll2f2j7mfffMWYWyr4BuBy9ySV6vM=";
+      })
+    ];
+
     nativeBuildInputs = with pkgs; [ which ];
 
-    installPhase = ''
-      runHook preInstall
-      installPlugin bin/bimp
-      runHook postInstall
-    '';
+    installFlags = [
+      "SYSTEM_INSTALL_DIR=${placeholder "out"}/${gimp.targetPluginDir}/bimp"
+    ];
+
+    installTargets = [ "install-admin" ];
 
     meta = with lib; {
       description = "Batch Image Manipulation Plugin for GIMP";
```
