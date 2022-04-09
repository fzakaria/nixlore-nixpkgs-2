From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: filebeat: missing modules
Date: Sat, 09 Apr 2022 22:41:21 +0000
Message-ID: <168067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168067
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Enabling the nginx module in the filebeat service results in the service crashing because it cannot find and load the module.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Conigure filebeat with [appropriate module configuration](https://www.elastic.co/guide/en/beats/filebeat/7.16/filebeat-module-nginx.html)
```nix
{ config, pkgs, lib, ... }:
{
  services.nginx.enable = true;
  # [...]
  services.filebeat = {
    enable = true;
    package = pkgs.filebeat7;
    modules.nginx = let nginxLogPath = "/var/log/nginx/";
    in {
      access = {
        enabled = true;
        var.paths = map (x: nginxLogPath + x) [ "access.log*" ];
      };
      error = {
        enabled = true;
        var.paths = map (x: nginxLogPath + x) [ "error.log*" ];
      };
    };
  };
}
```
2. `nixos-rebuild`
3. `systemctl status filebeat` → Failed to start Filebeat log shipper.

```console
> journalctl -eu filebeat
[...]
INFO        instance/beat.go:328        Setup Beat: filebeat; Version: 7.16.1
INFO        [index-management]        idxmgmt/std.go:184        Set output.elasticsearch.index to 'filebeat-7.16.1' as ILM is enabled.
INFO        [esclientleg]        eslegclient/connection.go:102        elasticsearch url: https://[...].aws.cloud.es.io:443
INFO        [publisher]        pipeline/module.go:113        Beat name: [...]
ERROR        [modules]        fileset/modules.go:142        Not loading modules. Module directory not found: /nix/store/x2nzjy32zlh47pbbblcx6mk7nldm27ig-filebeat-7.16.1/bin/module
INFO        instance/beat.go:461        filebeat stopped.
ERROR        instance/beat.go:1015        Exiting: no modules or inputs enabled and configuration reloading disabled. What files do you want me to watch?
Exiting: no modules or inputs enabled and configuration reloading disabled. What files do you want me to watch?
filebeat.service: Main process exited, code=exited, status=1/FAILURE
[...]
```

### Expected behavior

The `filebeat.service` starts and runs without issues.

### Additional context

filebeat expects modules files within the non-existent `/nix/store/...-filebeat-7.16.1/bin/module` folder.
The `/nix/store/...-filebeat-7.16.1/bin` only contains the `filebeat` executable.

### Notify maintainers

@fadenb @basvandijk

### Metadata

```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.108, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.336755.efea022d6fe, home-manager-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168067
