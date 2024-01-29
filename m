From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: G'Mic missing from Krita
Date: Mon, 29 Jan 2024 04:36:10 +0000
Message-ID: <163645.c1913946544@nixpkgs.nixlore.dev>
In-Reply-To: <163645@nixpkgs.nixlore.dev>
References: <163645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163645#issuecomment-1913946544
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres, Option 1 is terrible, I'd never ask for that :smiley:.

I was asking if krita's gmic-qt should be included as a "variant" in `pkgs/tools/graphics/gmic-qt/default.nix`, effectively does the same as option 2
Like this
```diff
diff --git a/pkgs/tools/graphics/gmic-qt/default.nix b/pkgs/tools/graphics/gmic-qt/default.nix
index a67479e4ffd5..5b2c57b7d3dc 100644
--- a/pkgs/tools/graphics/gmic-qt/default.nix
+++ b/pkgs/tools/graphics/gmic-qt/default.nix
@@ -29,20 +29,23 @@
 
 let
   variants = {
     gimp = {
       extraDeps = [
         gimp
         gimp.gtk
       ];
       description = "GIMP plugin for the G'MIC image processing framework";
     };
+    krita = {
+      ...
+    };
 
     standalone = {
       description = "Versatile front-end to the image processing framework G'MIC";
     };
   };
 
 in
 
 assert lib.assertMsg
   (builtins.hasAttr variant variants)

```
I think it's best to keep it as a completely separate package, because both packages will never have matching versions.
