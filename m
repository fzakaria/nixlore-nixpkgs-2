From: "mfenniak" <mfenniak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unifi-poller prometheus exporter module no longer functional in NixOS
Date: Tue, 15 Nov 2022 22:37:30 +0000
Message-ID: <201388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201388
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The upgrade of unifi-poller in #199854 has changed the executable name, and the related Prometheus exporter configuration by NixOS module no longer works.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable unifi-poller in NixOS:
```
  services.prometheus.exporters.unifi-poller = {
    enable = true;
    controllers = [{
      url = "https://${unifiHost}";
      user = "readonly";
      pass = /etc/nixos/unifi.pass;
    }];
  };
```
2. Observe that the systemd process can't start...
```
$ sudo systemctl status prometheus-unifi-poller-exporter.service
× prometheus-unifi-poller-exporter.service
     Loaded: loaded (/etc/systemd/system/prometheus-unifi-poller-exporter.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Tue 2022-11-15 15:28:37 MST; 4min 26s ago
   Duration: 120ms
    Process: 58603 ExecStart=/nix/store/xd468v1nibc91mgpflgzq8pwd6ylqxvl-unifi-poller-2.1.7/bin/unifi-poller --config />
   Main PID: 58603 (code=exited, status=203/EXEC)
         IP: 0B in, 0B out
        CPU: 118ms

$ journalctl -u prometheus-unifi-poller-exporter.service
...
Nov 15 15:28:37 anxi systemd[1]: Started prometheus-unifi-poller-exporter.service.
Nov 15 15:28:37 anxi systemd[58603]: prometheus-unifi-poller-exporter.service: Failed to locate executable /nix/store/xd468v1nibc91mgpflgzq8pwd6ylqxvl-unifi-poller-2.1.7/bin/unifi-poller: No such file or directory
Nov 15 15:28:37 anxi systemd[58603]: prometheus-unifi-poller-exporter.service: Failed at step EXEC spawning /nix/store/xd468v1nibc91mgpflgzq8pwd6ylqxvl-unifi-poller-2.1.7/bin/unifi-poller: No such file or directory
Nov 15 15:28:37 anxi systemd[1]: prometheus-unifi-poller-exporter.service: Main process exited, code=exited, status=203/EXEC
...
```


It appears that the upgrade from 2.1.3 has changed the binary name from unifi-poller to unpoller, and the NixOS module has not had an associated change to support it.

```
$ find /nix/store/dy9fvwy9jrfqphwj1bfvbvra3xfryacx-unifi-poller-2.1.3
/nix/store/dy9fvwy9jrfqphwj1bfvbvra3xfryacx-unifi-poller-2.1.3
/nix/store/dy9fvwy9jrfqphwj1bfvbvra3xfryacx-unifi-poller-2.1.3/bin
/nix/store/dy9fvwy9jrfqphwj1bfvbvra3xfryacx-unifi-poller-2.1.3/bin/unifi-poller

$ find /nix/store/xd468v1nibc91mgpflgzq8pwd6ylqxvl-unifi-poller-2.1.7
/nix/store/xd468v1nibc91mgpflgzq8pwd6ylqxvl-unifi-poller-2.1.7
/nix/store/xd468v1nibc91mgpflgzq8pwd6ylqxvl-unifi-poller-2.1.7/bin
/nix/store/xd468v1nibc91mgpflgzq8pwd6ylqxvl-unifi-poller-2.1.7/bin/unpoller
```

### Expected behavior
When the NixOS module `unifi-poller` is enabled, the service it creates should start up.

### Notify maintainers

@fpletz - merged #199854
@ryantm - bot created #199854

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.78, NixOS, 22.11 (Raccoon), 22.11pre426637.013fcdd1068`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"mfenniak, nixos"`
 - channels(mfenniak): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201388
