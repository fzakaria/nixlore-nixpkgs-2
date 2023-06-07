From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirt config script: "cp: not replacing" fatal error
Date: Wed, 07 Jun 2023 19:10:02 +0000
Message-ID: <236501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236501
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I got the following error:
```
× libvirtd-config.service - Libvirt Virtual Machine Management Daemon - configuration
     Loaded: loaded (/etc/systemd/system/libvirtd-config.service; linked; preset: enabled)
     Active: failed (Result: exit-code) since Wed 2023-06-07 20:39:13 CEST; 1s ago
    Process: 1075881 ExecStart=/nix/store/1g45vc8xp1wvssznn5w3igqc012m3pij-unit-script-libvirtd-config-start/bin/libvirtd-config-start (code=exited, status=1/FAILURE)
   Main PID: 1075881 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 14ms

Jun 07 20:39:13 orca systemd[1]: Starting Libvirt Virtual Machine Management Daemon - configuration...
Jun 07 20:39:13 orca libvirtd-config-start[1075898]: cp: not replacing '/var/lib/libvirt/qemu/networks/default.xml'
Jun 07 20:39:13 orca systemd[1]: libvirtd-config.service: Main process exited, code=exited, status=1/FAILURE
Jun 07 20:39:13 orca systemd[1]: libvirtd-config.service: Failed with result 'exit-code'.
Jun 07 20:39:13 orca systemd[1]: Failed to start Libvirt Virtual Machine Management Daemon - configuration.
```

### Steps To Reproduce
Unknown. Making sure some configs in `/var/lib/libvirt/qemu` are customized, then the config start script fails.

### Expected behavior
It should continue on such errors.

### Additional context
Add any other context about the problem here.

### Notify maintainers
idk @fpletz 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.29, NixOS, 23.11 (Tapir), 23.11.20230606.0ce0c73`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.0pre20230518_b1c34c0`
 - nixpkgs: `/etc/nix-flake-channels/nixpkgs` (0ce0c7310efd4d69654e58eee5a417e1f984df49)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236501
