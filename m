From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Conflicting versions of nixos-container
Date: Thu, 04 Aug 2022 11:21:57 +0000
Message-ID: <185126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185126
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Creating and running nixos flake containers using nixos-container works fine, but updating or reloading the container using systemctl fails.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a flake.nix file with the following content:
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }: {

    nixosConfigurations.container = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        {
          services.nginx.enable = true;

          system.configurationRevision = nixpkgs.lib.mkIf (self ? rev) self.rev;

          system.stateVersion = "22.11";

          boot.isContainer = true;
          networking.useDHCP = false;
          networking.firewall.allowedTCPPorts = [ 80 ];
          networking.hostName = "nginx";
        }
      ];
    };

  };
}
```
2. Create and start the container
```
sudo nixos-container create nginx --flake .#container
sudo nixos-container start nginx
```
It should be possible to access the nginx-server using the IP-address provided.

3. Try to update or reload the container:
```
sudo nixos-container update nginx --flake .#container
```
or
```
sudo systemctl reload container@nginx.service
```
### Expected behavior

The container is reloaded

### Actual behavior
```
$ sudo systemctl reload container@nginx.service
Job for container@nginx.service failed.
See "systemctl status container@nginx.service" and "journalctl -xeu container@nginx.service" for details.

$ journalctl  -u container@nginx.service | tail
Aug 04 12:12:21 church systemd[1]: Started Container 'nginx'.
Aug 04 12:12:22 church container nginx[385441]:
Aug 04 12:12:22 church container nginx[385441]:
Aug 04 12:12:22 church container nginx[385441]: <<< Welcome to NixOS 22.11.20220731.5857574 (x86_64) - console >>>
Aug 04 12:12:22 church container nginx[385441]:
Aug 04 12:12:22 church container nginx[385441]:
Aug 04 12:39:40 church systemd[1]: Reloading Container 'nginx'...
Aug 04 12:39:40 church container nginx[440465]: /nix/store/m69d28p2qzikpba8hlhpms695r0spqfh-nixos-container/bin/nixos-container: container ‘nginx’ does not exist
Aug 04 12:39:40 church systemd[1]: container@nginx.service: Control process exited, code=exited, status=2/INVALIDARGUMENT
Aug 04 12:39:40 church systemd[1]: Reload failed for Container 'nginx'.
```
### Additional context

For some reason, it looks like the nixos-container I'm using at the command line and the one used by systemctl is different:
```
$ realpath `which nixos-container`
/nix/store/xr0ng07ywjhqx2qdkynlm27iyl2qpsdv-nixos-container/bin/nixos-container
```
In contrast, `/etc/systemd/system/container@.service` specifies that `ExecReload=/nix/store/9r1sk43ng20rb6g7as6zmx953y89byv6-reload-container` and that file contains the following:
```
#! /nix/store/lj2bdg618093ny9505d0nzzjdq0fwp8a-bash-5.1-p16/bin/bash -e
/nix/store/m69d28p2qzikpba8hlhpms695r0spqfh-nixos-container/bin/nixos-container run "$INSTANCE" -- \
  bash --login -c "${SYSTEM_PATH:-/nix/var/nix/profiles/system}/bin/switch-to-configuration test"
```
In other words, they are using different versions of nixos-container. When I run `sudo /nix/store/m69d28p2qzikpba8hlhpms695r0spqfh-nixos-container/bin/nixos-container list`, it also doesn't list any containers, even though `sudo nixos-container list` does correctly report the nginx-container.

Looking further at the two versions of nixos-container, the xr0ng-version uses `/etc/containers` as the `configurationDirectory`, while the m69d2-version uses `/etc/nixos-containers`.

Now, the question is, why does that reload-container script point to a different version of nixos-container, and why do the different versions of nixos-container use different `configurationDirectory` values?

### Notify maintainers

@adisbladis I see you touched nixos-container.pl last. Any input?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.49, NixOS, 22.11 (Raccoon), 22.11pre397203.12363fb6d89`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nix2105-21.05, nixos, nixos-unstable"`
 - channels(munksgaard): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185126
