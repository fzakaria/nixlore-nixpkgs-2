From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.magick: init at 1.6.0
Date: Tue, 18 Jul 2023 18:41:57 +0000
Message-ID: <243687.c1640756131@nixpkgs.nixlore.dev>
In-Reply-To: <243687@nixpkgs.nixlore.dev>
References: <243687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243687#issuecomment-1640756131
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way "disabled" is implemented, only the initial value is taken into account (which is kinda sad), this works: 
```
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 8216901b035..a8cf7c9aace 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -478,7 +478,10 @@ with prev;
     ];
   });
 
-  magick = prev.magick.overrideAttrs (oa: {
+  magick =
+    (prev.luaLib.overrideLuarocks prev.magick
+    { disabled = !isLuaJIT; }
+    ).overrideAttrs (oa: {
     buildInputs = oa.buildInputs ++ [
       imagemagick
     ];
@@ -493,8 +496,6 @@ with prev;
         --replace @nix_wand@ ${imagemagick}/lib/libMagickWand-7.Q16HDRI.so
     '';
 
-    # Requires ffi
-    disabled = !isLuaJIT;
   });
 
   mpack = prev.mpack.overrideAttrs (drv: {
   ```
