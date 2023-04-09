From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/auto-cpufreq: Add configuration support.
Date: Sun, 09 Apr 2023 17:03:29 +0000
Message-ID: <223645.c1501171256@nixpkgs.nixlore.dev>
In-Reply-To: <223645@nixpkgs.nixlore.dev>
References: <223645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223645#issuecomment-1501171256
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> an empty /etc/auto-cpufreq.conf is created, when services.auto-cpufreq.settings is unset/default, but that doesn't change the behavior of auto-cpufreq.

you can add mkIf (cfg.settings != {})

You're using /etc, but instead you can specify the --config option in ExecStart.

The unit file from the derivation is used, but you should be able to override it and use that instead of restartTrigger (since a changed execstart would restart automatically). 

(The empty execstart tells systemd to toss the existing values since it's multi-value)

```patch
diff --git a/nixos/modules/services/hardware/auto-cpufreq.nix b/nixos/modules/services/hardware/auto-cpufreq.nix
index 5a8b7c8e43c5..a32404fbcdcc 100644
--- a/nixos/modules/services/hardware/auto-cpufreq.nix
+++ b/nixos/modules/services/hardware/auto-cpufreq.nix
@@ -27,15 +27,19 @@ in {
 
   config = mkIf cfg.enable {
     environment.systemPackages = [ pkgs.auto-cpufreq ];
-    environment.etc.${cfgFilename}.source = cfgFile;
 
     systemd = {
       packages = [ pkgs.auto-cpufreq ];
       services.auto-cpufreq = {
         # Workaround for https://github.com/NixOS/nixpkgs/issues/81138
         wantedBy = [ "multi-user.target" ];
-        restartTriggers = [ cfgFile ];
         path = with pkgs; [ bash coreutils ];
+        serviceConfig = {
+          ExecStart = [
+            ""
+            "${pkgs.auto-cpufreq}/bin/auto-cpufreq --config ${cfgFile}"
+          ];
+        };
       };
     };
   };
```
