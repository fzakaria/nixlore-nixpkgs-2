From: "EtienneBruines" <EtienneBruines@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iptables comment extension missing
Date: Tue, 11 Jul 2023 14:24:31 +0000
Message-ID: <242853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242853
X-GitHub-Login: EtienneBruines
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`iptables` does not support the `comment` extension - perhaps a missing kernel module.

I want to run:
`/nix/store/bk64i8j6ldbxnbz6zaw4690xwv7pvr5r-iptables-1.8.9/bin/iptables -t nat -A CNI-f6981af28d287fcd5b5a816e -d 172.26.64.7/20 -j ACCEPT -m comment --comment name: "nomad" id: "7a7a94ba-3fce-b6c9-b9ee-265eaa5fa2c0" --wait`

But that outputs:
```
Warning: Extension comment revision 0 not supported, missing kernel module?
Bad argument `nomad'
Try `iptables -h' or 'iptables --help' for more information.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install iptables
2. Run the command

### Expected behavior
No error.

Without configuring the CNI stuff, I would expect an error to occur when following the reproducing steps, just not an error about the extension `comment`.

### Screenshots
N/A

### Additional context
Trying to run Docker Containers using HashiCorp Nomad with the `cni-plugins` enabled.

A snippet of my config (modified to be smaller to share):
```nix
{ config, lib, pkgs, ipAddress, datacenter, ... }:

let
  unstable = import <nixos-unstable> { config = { allowUnfree = true; }; };
in
{
  # Firewall rules for nomad
  networking.firewall.allowedTCPPorts = lib.mkAfter [ 4646 4647 ];

  # Some attempts to run a specific kernel or with some modules I found in other issues.
  # Removing these lines does not improve the situation.
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.kernelModules = [
    "iptable_nat"
    "iptable_filter"
    "xt_nat"
  ];

  # The nomad service itself
  services.nomad = {
    enable = true;
    package = unstable.nomad_1_5;
    extraPackages = with pkgs; [
      cni-plugins
      consul
    ];
    enableDocker = true;
    settings = {
      bind_addr = "0.0.0.0";
      region = "global";
      datacenter = "dc1";
      data_dir = "/var/lib/nomad";
      server = {
        enabled = true;
        bootstrap_expect = 1;
      };
      client = {
        enabled = true;
        servers = [ "localhost" ];
        cni_path = "${pkgs.cni-plugins}/bin";
      };
    };
  };
  virtualisation.docker = {
    enable = true;
  };
}
```
I have an Ubuntu 22.04.2 LTS server available where everything works as intended. There I'm using `iptables v1.8.7 (nf_tables)` and could potentially check what modules are loaded/needed (if only I knew how).

From that running Ubuntu server:
```
$ lsmod # some entries that might be interesting
nf_tables             249856  1072 nft_compat,nft_counter,nft_chain_nat
ip_tables              32768  0
xt_comment             16384  54
x_tables               53248  10 xt_conntrack,nft_compat,xt_multiport,xt_tcpudp,xt_addrtype,xt_nat,xt_comment,ip_tables,xt_MASQUERADE,xt_mark
```
From the not-yet-working NixOS server:
```
$ lsmod # some entries are missing, e.g. xt_comment and nft_counter, whatever those might be
nf_tables             356352  333 nft_compat,nft_chain_nat
ip_tables              28672  0
x_tables               53248  11 xt_conntrack,ip6t_rpfilter,nft_compat,xt_LOG,xt_tcpudp,xt_addrtype,xt_nat,ipt_rpfilter,xt_pkttype,ip_tables,xt_MASQUERADE
```
### Notify maintainers
iptables: @fpletz
cni-plugins: @cstrahan @adisbladis @saschagrunert @vdemeester

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.2, NixOS, 23.05 (Stoat), 23.05.1875.8df7a67abaf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
(Also is an issue with the current 6.1 kernel, and the hardened kernel.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242853
