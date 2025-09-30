From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting locale to "eo" causes NixOS to fail to build, citing "unknown keysym 'left_double_quotation_mark'"
Date: Tue, 30 Sep 2025 06:57:35 +0000
Message-ID: <179607.c3350264468@nixpkgs.nixlore.dev>
In-Reply-To: <179607@nixpkgs.nixlore.dev>
References: <179607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179607#issuecomment-3350264468
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why don't you just fix this by adding an exception?
```diff
--- a/nixos/modules/config/console.nix
+++ b/nixos/modules/config/console.nix
@@ -9,7 +9,10 @@ let
 
   makeColor = i: lib.concatMapStringsSep "," (x: "0x" + lib.substring (2 * i) 2 x);
 
-  isUnicode = lib.hasSuffix "UTF-8" (lib.toUpper config.i18n.defaultLocale);
+  isUnicode =
+    lib.hasSuffix "UTF-8" (lib.toUpper config.i18n.defaultLocale)
+    || config.i18n.defaultLocale == "eo"  # esperanto is unicode but lacks the suffix
+    ;
 
   optimizedKeymap =
     pkgs.runCommand "keymap"
```

Detecting the encoding at boot is error prone and wasteful since it's already known.
