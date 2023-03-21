From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidpi: remove
Date: Tue, 21 Mar 2023 07:54:29 +0000
Message-ID: <222236.c1477403727@nixpkgs.nixlore.dev>
In-Reply-To: <222236@nixpkgs.nixlore.dev>
References: <222236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222236#issuecomment-1477403727
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The kernel should pick a bigger font as of the current unstable, though we might want to set it higher on a per-device basis if it's still not big enough.

The kernel does but by default nixos provides a font in `/etc/vconsole.conf`, so while in early boot I get large fonts, those get downgraded after the configuration file is processed.
So just now having the high dpi option actually put a better font in place. After this pull request it will regress unless we have something like that:

```
diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
index 7c8a45bc531..3fd03f0ad15 100644
--- a/nixos/modules/config/console.nix
+++ b/nixos/modules/config/console.nix
@@ -46,8 +46,8 @@ in
 
     font = mkOption {
       type = with types; nullOr (either str path);
-      default = "Lat2-Terminus16";
-      example = "LatArCyrHeb-16";
+      default = null;
+      example = "Lat2-Terminus16";
       description = mdDoc ''
         The font used for the virtual consoles.  Leave empty to use
         whatever the {command}`setfont` program considers the
```
