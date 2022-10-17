From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] banking: fix gi introspection and darwin build
Date: Mon, 17 Oct 2022 06:12:14 +0000
Message-ID: <196355.c1280338921@nixpkgs.nixlore.dev>
In-Reply-To: <196355@nixpkgs.nixlore.dev>
References: <196355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196355#issuecomment-1280338921
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linked issue states that strictDeps should only be disabled as a last resort, and gobject-introspection's hooks run properly when it is put in nativeBuildInputs. Moving gobject-introspection to nativeBuildInputs, I was able to build and run the app on x86_64-darwin.

```diff
--- a/pkgs/applications/office/banking/default.nix
+++ b/pkgs/applications/office/banking/default.nix
@@ -13,6 +13,7 @@
 , gobject-introspection
 , libadwaita
 , librsvg
+, gtk4
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -40,10 +41,11 @@ python3.pkgs.buildPythonApplication rec {
     ninja
     pkg-config
     wrapGAppsHook4
+    gobject-introspection
+    gtk4
   ];
 
   buildInputs = [
-    gobject-introspection
     libadwaita
     librsvg
   ];
```
