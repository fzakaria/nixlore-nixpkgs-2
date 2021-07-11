From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't override Wayland package via programs.xwayland.package
Date: Sun, 11 Jul 2021 18:01:21 +0000
Message-ID: <129922.c877839404@nixpkgs.nixlore.dev>
In-Reply-To: <129922@nixpkgs.nixlore.dev>
References: <129922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129922#issuecomment-877839404
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtrees you can use `package = lib.mkForce unstable.xwayland;` as a "workaround" (also requires `lib` in `{ config, pkgs, lib, ... }:`).

@lyodaom we should likely apply this change to the XWayland package:
```diff
diff --git a/nixos/modules/programs/xwayland.nix b/nixos/modules/programs/xwayland.nix
index 7e9a424a715..f6a0737a0ef 100644
--- a/nixos/modules/programs/xwayland.nix
+++ b/nixos/modules/programs/xwayland.nix
@@ -25,6 +25,9 @@ in

     package = mkOption {
       type = types.path;
+      default = pkgs.xwayland.override (oldArgs: {
+        inherit (cfg) defaultFontPath;
+      });
       description = "The Xwayland package";
     };

@@ -37,9 +40,5 @@ in

     environment.systemPackages = [ cfg.package ];

-    programs.xwayland.package = pkgs.xwayland.override (oldArgs: {
-      inherit (cfg) defaultFontPath;
-    });
-
   };
 }
```

Ideally with `defaultText = literalExample ''...` to provide a nice textual example in `man configuration.nix`, etc.
