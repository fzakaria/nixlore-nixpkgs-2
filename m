From: "mfed3" <mfed3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS Syncthing "merge-syncthing-config" fails configuration updater preventing Syncthing service from running
Date: Mon, 24 Jul 2023 00:32:15 +0000
Message-ID: <245121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245121
X-GitHub-Login: mfed3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In unstable channel, NixOS Syncthing `merge-syncthing-config` fails to run the configuration updater preventing Syncthing service from running. The error seems to have to do with additional unnecessary quotes being injected into the Syncthing config such as the characters ''. (See below).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Switch from nix pkgs stable to unstable using a syncthing config containing a `settings` section (switches from version 1.23.4 to 1.23.6.
2. Note that the schema changes in 1.23.6 to add `services.syncthing.settings` instead of `services.syncthing` (used when defining folders and devices)
2a. See 1.23.4: https://search.nixos.org/options?channel=23.05&show=services.syncthing.devices&from=0&size=50&sort=relevance&type=packages&query=syncthing
2b. See 1.23.6: https://search.nixos.org/options?channel=unstable&show=services.syncthing.settings.devices&from=0&size=50&sort=relevance&type=packages&query=syncthing
4. Run `nixos-rebuild switch --upgrade`. The build will pass compilation check but fail in the syncthing config update phase, preventing the service from running

### Expected behavior

`merge-syncthing-config` should not throw `jq: error: syntax error, unexpected INVALID_CHARACTER` error and should successfully populate the Syncthing config as it did in the previous version

### Screenshots
```
[myuser@mycomputer:~]$ sudo nixos-rebuild switch --upgrade
unpacking channels...
building Nix...
building the system configuration...
activating the configuration...
setting up /etc...
reloading user units for myuser...
setting up tmpfiles
warning: the following units failed: syncthing-init.service

× syncthing-init.service - Syncthing configuration updater
     Loaded: loaded (/etc/systemd/system/syncthing-init.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Sun 2023-07-23 20:15:30 EDT; 38ms ago
    Process: 44451 ExecStart=/nix/store/jgvf4vcqfnk9xdfk44ck0jx7awiqcwgz-merge-syncthing-config (code=exited, status=3)
   Main PID: 44451 (code=exited, status=3)
         IP: 26.9K in, 1.7K out
        CPU: 8ms

Jul 23 20:15:30 mycomputer systemd[1]: Starting Syncthing configuration updater...
Jul 23 20:15:30 mycomputer jgvf4vcqfnk9xdfk44ck0jx7awiqcwgz-merge-syncthing-config[44459]: jq: error: syntax error, unexpected INVALID_CHARACTER (Unix shell quoting issues?) at <top-level>, line 2:
Jul 23 20:15:30 mycomputer jgvf4vcqfnk9xdfk44ck0jx7awiqcwgz-merge-syncthing-config[44459]:         "devices": (''[]'' + .devices),
Jul 23 20:15:30 mycomputer jgvf4vcqfnk9xdfk44ck0jx7awiqcwgz-merge-syncthing-config[44459]: jq: error: syntax error, unexpected INVALID_CHARACTER (Unix shell quoting issues?) at <top-level>, line 3:
Jul 23 20:15:30 mycomputer jgvf4vcqfnk9xdfk44ck0jx7awiqcwgz-merge-syncthing-config[44459]:         "folders": (''[]'' + .folders)
Jul 23 20:15:30 mycomputer jgvf4vcqfnk9xdfk44ck0jx7awiqcwgz-merge-syncthing-config[44459]: jq: 2 compile errors
Jul 23 20:15:30 mycomputer systemd[1]: syncthing-init.service: Main process exited, code=exited, status=3/NOTIMPLEMENTED
Jul 23 20:15:30 mycomputer systemd[1]: syncthing-init.service: Failed with result 'exit-code'.
Jul 23 20:15:30 mycomputer systemd[1]: Failed to start Syncthing configuration updater.
Jul 23 20:15:30 mycomputer systemd[1]: syncthing-init.service: Consumed 8ms CPU time, received 26.9K IP traffic, sent 1.7K IP traffic.
warning: error(s) occurred while switching to the new configuration



× syncthing-init.service - Syncthing configuration updater
     Loaded: loaded (/etc/systemd/system/syncthing-init.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Sun 2023-07-23 20:15:30 EDT; 38ms ago
    Process: 44451 ExecStart=/nix/store/jgvf4vcqfnk9xdfk44ck0jx7awiqcwgz-merge-syncthing-config (code=exited, status=3)
   Main PID: 44451 (code=exited, status=3)
         IP: 26.9K in, 1.7K out
        CPU: 8ms
```
### Additional context

Note that this merge function will fail even with a blank settings defined like so, proving that there are no issues in my user specific config:
```
{ config, lib, pkgs, ... }:

{  
  services.syncthing = {
    enable = true;
    dataDir = "/home/myuser";
    user = "myuser";
    openDefaultPorts = true;
    overrideDevices = true;
    overrideFolders = true;
    settings = {

    };
  };
}
```
### Notify maintainers

For situational awareness, adding maintainer of `pkgs/applications/networking/syncthing/default.nix`
~~@r-ryantm~~

Developers who last modified `nixos/modules/services/networking/syncthing.nix`
@Lassulus and @doronbehar

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.4.4, NixOS, 23.11 (Tapir), 23.11pre506474.12303c652b8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245121
