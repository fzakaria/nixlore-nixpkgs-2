From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker-prune.service should start after the docker service.
Date: Thu, 22 Sep 2022 16:35:44 +0000
Message-ID: <192455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192455
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

While deploying a machine via deploy-rs, I had this error:
```
activating the configuration...
setting up /etc...
restarting systemd...
reloading user units for nova...
setting up tmpfiles
reloading the following units: bazel-remote.service, dbus.service, firewall.service, reload-systemd-vconsole-setup.service
restarting the following units: dhcpcd.service, docker-prune.timer, nix-daemon.service, sshd.service, systemd-journald.service
starting the following units: audit.service, datadog-agent.service, docker.socket, gitlab-runner.service, kmod-static-nodes.service, logrotate-checkconf.service, mount-pstore.service, network-local-commands.service, network-setup.service, nscd.service, resolvconf.service, systemd-modules-load.service, systemd-sysctl.service, systemd-timesyncd.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket
the following new units were started: systemd-vconsole-setup.service
warning: the following units failed: docker-prune.service


× docker-prune.service - Prune docker resources
     Loaded: loaded (/etc/systemd/system/docker-prune.service; linked; preset: enabled)
     Active: failed (Result: exit-code) since Thu 2022-09-22 12:30:31 UTC; 13s ago
TriggeredBy: ● docker-prune.timer
    Process: 1114607 ExecStart=/nix/store/yqjry4lvgglk5dhb9crsvc42cdq76lxv-unit-script-docker-prune-start/bin/docker-prune-start (code=exited, status=1/FAILURE)
   Main PID: 1114607 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 31ms
```
### Steps To Reproduce
```
  virtualisation.docker = {
    enable = true;
    autoPrune = {
      enable = true;
   };
};
```
Then stop docker or deploy the service from scratch, my belief is that docker-prune can start before docker.service and thus fail since it can't access the docker daemon.

### Expected behavior
No systemd error whatever the configuration. I believe a patch like this should fix it but I am no systemd expert:
```
diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index 66c94f30088..f8bcb7d62fb 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -216,6 +216,9 @@ in
 
         serviceConfig.Type = "oneshot";
 
+        after = [ "docker.service" ];
+        requires = [ "docker.service" ];
+
         script = ''
           ${cfg.package}/bin/docker system prune -f ${toString cfg.autoPrune.flags}
```
### Notify maintainers

@bachp from blame

### Metadata
current unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192455
