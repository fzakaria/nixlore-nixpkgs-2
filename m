From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: 2.14.0 -> 2.14.2
Date: Tue, 21 Mar 2023 13:09:38 +0000
Message-ID: <222229.rc1143348176@nixpkgs.nixlore.dev>
In-Reply-To: <222229.rc1143152367@nixpkgs.nixlore.dev>
References: <222229@nixpkgs.nixlore.dev> <222229.rc1143152367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222229#discussion_r1143348176
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
> @@ -67,12 +67,6 @@ let
> [...]
> -        <edit mode="append" name="antialias">
> -          ${fcBool cfg.antialias}
> -        </edit>
> -        <edit mode="append" name="rgba">
> -          <const>${cfg.subpixel.rgba}</const>
> -        </edit>
>          <edit mode="append" name="lcdfilter">
>            <const>lcd${cfg.subpixel.lcdfilter}</const>

Maybe something like

```patch
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -350,8 +350,8 @@ in
           };
 
           style = mkOption {
-            type = types.enum [ "hintnone" "hintslight" "hintmedium" "hintfull" ];
-            default = "hintslight";
+            type = types.enum [ "none" "slight" "medium" "full" ];
+            default = "slight";
             description = lib.mdDoc ''
               Hintstyle is the amount of font reshaping done to line up
               to the grid.
@@ -361,6 +361,14 @@ in
               be a crisp font that aligns well to the pixel grid but will lose
               a greater amount of font shape.
             '';
+            apply =
+              val:
+              let
+                from = "fonts.fontconfig.hinting.style";
+                val' = lib.removePrefix "hint" val;
+                warning = "The option `${from}` contains a deprecated value `${val}`. Use `${val'}` instead.";
+              in
+              lib.warnIf (lib.hasPrefix "hint") warning val';
           };
         };
 
```
