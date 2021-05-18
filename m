From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Tue, 18 May 2021 17:33:16 +0000
Message-ID: <108055.rc634608730@nixpkgs.nixlore.dev>
In-Reply-To: <108055.rc633967745@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev> <108055.rc633967745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#discussion_r634608730
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +    openFirewall = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = "Open ports in the firewall for Pi-hole FTL.";
> +    };
> +
> +    config = mkOption {

Here's roughly what I'd do (untested):

```diff
diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
index 02a49d415c7..77bbc1a47e8 100644
--- a/nixos/modules/services/networking/pihole-ftl.nix
+++ b/nixos/modules/services/networking/pihole-ftl.nix
@@ -12,6 +12,7 @@ let
   stateDir = "/etc/pihole";
   confFile = "${stateDir}/pihole-FTL.conf";
   logFile = "/var/log/pihole-FTL.log";
+  confText = pkgs.writeText "pihole-FTL.conf" cfg.config;
 
 in
 {
@@ -50,7 +51,7 @@ in
 
     systemd.tmpfiles.rules = [
       "d '${stateDir}' 0700 pihole pihole - -"
-      "f '${confFile}' 0400 pihole pihole - '${cfg.config}'"
+      "L+ '${confFile}' 0400 pihole pihole - '${confText}'"
       "f '${logFile}' 0700 pihole pihole - -"
     ];
 
```
