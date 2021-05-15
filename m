From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jupyter: set isSystemUser
Date: Sat, 15 May 2021 14:53:58 +0000
Message-ID: <122812.c841670834@nixpkgs.nixlore.dev>
In-Reply-To: <122812@nixpkgs.nixlore.dev>
References: <122812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122812#issuecomment-841670834
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for fixing this. I'll merge now if you want... but since you're in there already, how about switching from `users.users.<name>.createHome` to `systemd.services.<name>.serviceConfig.StateDirectory`? You get bonus points if you do!
>
> See [my reasoning](https://github.com/NixOS/nixpkgs/pull/115332#issuecomment-792287827) on why that would be a good change.
>
> No obligation, though. So let me know if you just want the merge now and I'm happy to oblige.

Thank you for the insight! I did try the following but couldn't get it working.
```patch
--- a/nixos/modules/services/development/jupyter/default.nix
+++ b/nixos/modules/services/development/jupyter/default.nix
@@ -173,7 +173,9 @@ in {
           JUPYTER_PATH = toString kernels;
         };
 
-        serviceConfig = {
+        serviceConfig = let
+          stateDir = "/var/lib/jupyter";
+        in {
           Restart = "always";
           ExecStart = ''${package}/bin/${cfg.command} \
             --no-browser \
@@ -184,7 +186,8 @@ in {
           '';
           User = cfg.user;
           Group = cfg.group;
-          WorkingDirectory = "~";
+          WorkingDirectory = stateDir;
+          StateDirectory = stateDir;
         };
       };
     })
@@ -194,8 +197,7 @@ in {
     (mkIf (cfg.enable && (cfg.user == "jupyter")) {
       users.extraUsers.jupyter = {
         extraGroups = [ cfg.group ];
-        home = "/var/lib/jupyter";
-        createHome = true;
+        home = "/var/lib/${config.systemd.services.jupyter.serviceConfig.StateDirectory}";
         useDefaultShell = true; # needed so that the user can start a terminal.
         isSystemUser = true;
       };
```
The service aborts with:
```
jupyter.service: Changing to the requested working directory failed: No such file or directory
jupyter.service: Failed at step CHDIR spawning /nix/store/...
```
