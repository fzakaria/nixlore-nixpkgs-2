From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ip vrf exec fails with BPF error
Date: Fri, 12 Nov 2021 19:38:13 +0000
Message-ID: <145673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145673
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
ip vrf exec is used to run commands inside a vrf-lite (thanks CumulusNetworks). It's really just multiple active routing tables, but without network namespaces.

### Steps To Reproduce
Steps to reproduce the behavior:
```
Script started on 2021-11-12 20:27:09+01:00 [TERM="screen" TTY="/dev/pts/3" COLUMNS="96" LINES="51"]
➜  ~ ip vrf list
Name              Table
-----------------------
vpn               1337
➜  ~ ip vrf exec vpn ping 1.1.1.1
Failed to load BPF prog: 'Operation not permitted'
➜  ~ sudo ip vrf exec vpn ping 1.1.1.1
[sudo] password for lillecarl:
Failed to load BPF prog: 'Operation not permitted'
➜  ~ exit

Script done on 2021-11-12 20:27:31+01:00 [COMMAND_EXIT_CODE="255"]
```
```
  systemd = {
    network = {
      enable = true;
      netdevs."vpn" = {
        enable = true;
        vrfConfig = {
          Table = 1337;
        };
        netdevConfig = {
          Kind = "vrf";
          Name = "vpn";
        };
      };
    };
  };
```
### Expected behavior
An error saying no route to host, unless you have routes in the VRF

### Screenshots

### Additional context
VRF means Virtual Routing and Forwarding. Having multiple routing tables is an essential feature to any router. It is also useful for a system running as a hypervisor, since you (like with VLANs) can isolate networks, but on layer 3 rather than layer 2.

### Notify maintainers

Not entirely sure who to ping here, could be kernel, could be userspace.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.76, NixOS, 21.05.3990.372e59d2af7 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.05.3990.372e59d2af7, nixos-hardware, unstable-21.11pre327669.b67e752c29f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
Maintainer information:
```yaml
not:
  sure: 1
```
Have not tested nixos-unstable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145673
