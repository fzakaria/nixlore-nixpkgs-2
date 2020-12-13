From: "gtorrico" <gtorrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme service fails at step NAMESPACE spawning
Date: Sun, 13 Dec 2020 17:45:30 +0000
Message-ID: <103121.c744042828@nixpkgs.nixlore.dev>
In-Reply-To: <103121@nixpkgs.nixlore.dev>
References: <103121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103121#issuecomment-744042828
X-GitHub-Login: gtorrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try putting this in your config and reporting back?

Thanks, I tried it:
```diff
diff --git a/machines/localhost/nixos/configuration.nix b/machines/localhost/nixos/configuration.nix
index f872df8..9d65010 100644
--- a/machines/localhost/nixos/configuration.nix
+++ b/machines/localhost/nixos/configuration.nix
@@ -1,4 +1,4 @@
-{ config, pkgs, ... }:
+{ config, pkgs, lib, ... }:
 {
   imports =
     [
@@ -207,6 +207,7 @@
   };

   systemd.services.nginx.serviceConfig.ProtectHome = "read-only";
+  systemd.services."acme-example.org".serviceConfig.ProtectSystem = (lib.mkForce false);

   time.timeZone = "America/New_York";
```

but the error persists:
```
reloading the following units: dbus.service
restarting the following units: nginx.service, polkit.service
the following new units were started: acme-fixperms.service, acme-example.org.timer
warning: the following units failed: acme-example.org.service

● acme-example.org.service - Renew ACME certificate for example.org
     Loaded: loaded (/nix/store/4lx0w41wz0rzybfwkik7ybqbm45ff1d5-unit-acme-example.org.service/acme-example.org.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Sun 2020-12-13 12:35:08 EST; 238ms ago
TriggeredBy: ● acme-example.org.timer
    Process: 21728 ExecStart=/nix/store/6gc4smw6raih3wy6si07aqd0q9cpls2m-unit-script-acme-example.org-start/bin/acme-example.org-start (code=exited, status=226/NAMESPACE)
   Main PID: 21728 (code=exited, status=226/NAMESPACE)
         IP: 0B in, 0B out
        CPU: 760us

Dec 13 12:35:08 localhost systemd[1]: Starting Renew ACME certificate for example.org...
Dec 13 12:35:08 localhost systemd[21728]: acme-example.org.service: Failed to set up mount namespacing: /run/systemd/unit-root/tmp/accounts: No such file or directory
Dec 13 12:35:08 localhost systemd[21728]: acme-example.org.service: Failed at step NAMESPACE spawning /nix/store/6gc4smw6raih3wy6si07aqd0q9cpls2m-unit-script-acme-example.org-start/bin/        acme-example.org-start: No such file or directory
Dec 13 12:35:08 localhost systemd[1]: acme-example.org.service: Main process exited, code=exited, status=226/NAMESPACE
Dec 13 12:35:08 localhost systemd[1]: acme-example.org.service: Failed with result 'exit-code'.
Dec 13 12:35:08 localhost systemd[1]: Failed to start Renew ACME certificate for example.org.
warning: error(s) occurred while switching to the new configuration
```
