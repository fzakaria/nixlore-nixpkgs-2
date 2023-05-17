From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: applied rfc42 and added some additional options
Date: Wed, 17 May 2023 13:49:25 +0000
Message-ID: <226088.rc1196555583@nixpkgs.nixlore.dev>
In-Reply-To: <226088.rc1196542347@nixpkgs.nixlore.dev>
References: <226088@nixpkgs.nixlore.dev> <226088.rc1196542347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226088#discussion_r1196555583
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -616,7 +610,7 @@ in {
>          };
>        };
>        syncthing-init = mkIf (
> -        cfg.devices != {} || cfg.folders != {} || cfg.extraOptions != {}
> +        cfg.settings.devices != {} || cfg.folders != {} || cfg.extraOptions != {}

Indeed this looks bad. What do you think about simplify it to:

```diff
diff --git i/nixos/modules/services/networking/syncthing.nix w/nixos/modules/services/networking/syncthing.nix
index b5ebda6da04..d5531409428 100644
--- i/nixos/modules/services/networking/syncthing.nix
+++ w/nixos/modules/services/networking/syncthing.nix
@@ -610,7 +610,7 @@ in {
         };
       };
       syncthing-init = mkIf (
-        cfg.settings.devices != {} || cfg.folders != {} || cfg.extraOptions != {}
+        cfg.settings != {}
       ) {
         description = "Syncthing configuration updater";
         requisite = [ "syncthing.service" ];
```
