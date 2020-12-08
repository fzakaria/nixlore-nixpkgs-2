From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: specialisation + flakes results in infinite recursion
Date: Tue, 08 Dec 2020 03:11:38 +0000
Message-ID: <97255.c740345436@nixpkgs.nixlore.dev>
In-Reply-To: <97255@nixpkgs.nixlore.dev>
References: <97255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97255#issuecomment-740345436
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's because of `specialArgs`. This patch works, though I'm not sure how robust it is:

```diff
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 03d7e749323..f52ff2d8da1 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -1,9 +1,10 @@
-{ config, lib, pkgs, modules, baseModules, ... }:
+args_@{ config, lib, pkgs, modules, baseModules, ... }:
 
 with lib;
 
 let
-
+  ignorekeys = [ "config" "lib" "pkgs" "modules" "baseModules" ];
+  args = filterAttrs (n: v: (!builtins.elem n ignorekeys)) args_;
 
   # This attribute is responsible for creating boot entries for
   # child configuration. They are only (directly) accessible
@@ -19,6 +20,7 @@ let
            (optionals childConfig.inheritParentConfig modules)
         ++ [ ./no-clone.nix ]
         ++ [ childConfig.configuration ];
+        specialArgs = args;
       }).config.system.build.toplevel
     ) config.specialisation;
 
```
