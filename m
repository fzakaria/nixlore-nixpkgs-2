From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot forward ports; iptables does not recognize `--to-destination` option
Date: Wed, 21 Apr 2021 14:48:03 +0000
Message-ID: <120069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120069
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Trying to use this type of config creates the expected firewall config, but that config fails

```
networking.nat = {
      enable = true;
      externalInterface = "enp1s0";
      #externalInterface = "enp2s0";
      internalInterfaces  = [ "br0" "tailscale0" ];
      forwardPorts = [{ sourcePort = 13443; destination = "192.168.3.10:13443"; proto = "tcp"; }];
    };
```

The errors

```
Apr 20 20:35:01 cmp-nix1 systemd[1]: Reloading Firewall.
Apr 20 20:35:01 cmp-nix1 firewall-reload[12061]: iptables: Bad rule (does a matching rule exist in that chain?).
Apr 20 20:35:01 cmp-nix1 firewall-reload[12062]: iptables: Bad rule (does a matching rule exist in that chain?).
Apr 20 20:35:04 cmp-nix1 firewall-reload[12205]: iptables v1.8.5 (legacy): unknown option "--to-destination"
Apr 20 20:35:04 cmp-nix1 firewall-reload[12205]: Try `iptables -h' or 'iptables --help' for more information.
Apr 20 20:35:04 cmp-nix1 firewall-reload[12048]: Failed to reload firewall... Stopping
Apr 20 20:35:04 cmp-nix1 systemd[1]: firewall.service: Control process exited, code=exited, status=1/FAILURE
Apr 20 20:35:04 cmp-nix1 systemd[1]: Reload failed for Firewall.
Apr 20 20:35:21 cmp-nix1 systemd[1]: Reloading Firewall.
```

I am currently using the Hardened Kernel with the following extra kernel modules

```
boot.kernelModules = [
    "sch_cake"
    "ipt_mark"
    "iptable_nat"
    "iptable_filter"
  ];
```

These are all the modules with "ip" loaded
```
[root@cmp-nix1:~/nix-config]# lsmod | grep ip
ip6table_nat           16384  1
ip6t_rpfilter          16384  1
ipt_rpfilter           16384  1
ip6table_raw           16384  1
iptable_raw            16384  1
nf_log_ipv6            16384  1
nf_log_ipv4            16384  1
nf_log_common          16384  2 nf_log_ipv4,nf_log_ipv6
ip6table_filter        16384  1
ip6_tables             36864  5 ip6table_filter,ip6table_raw,ip6table_nat
iptable_filter         16384  1
iptable_nat            16384  1
nf_nat                 49152  4 ip6table_nat,nf_nat_ftp,iptable_nat,xt_MASQUERADE
nf_defrag_ipv6         24576  1 nf_conntrack
nf_defrag_ipv4         16384  1 nf_conntrack
ip_tables              36864  4 iptable_filter,iptable_raw,iptable_nat
x_tables               45056  15 ip6table_filter,xt_conntrack,ip6table_raw,iptable_filter,ip6t_rpfilter,xt_LOG,xt_tcpudp,xt_comment,ip6_tables,ipt_rpfilter,xt_pkttype,iptable_raw,ip_tables,xt_MASQUERADE,xt_mark
```

**To Reproduce**
Steps to reproduce the behavior:
1. Using hardened kernel parameters (except scudo)
2. Add port forwarding to the NAT block
3. Add firewall allowed ports

**Expected behavior**
Firewall reload succeeds and port forwarding enabled


**Notify maintainers**
Unclear who are maintainer to me for NAT cause to me it seems the issue is a middle module. Just tagging last two committers for now.

@valeriangalliat @thatsmydoing

**Metadata**
```
[root@cmp-nix1:~/nix-config]# nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/a9g7p6fwanw66j5djzila7ql1hky759z-bash-interactive-4.4-p23-dev
copying path '/nix/store/a9g7p6fwanw66j5djzila7ql1hky759z-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.100-hardened1, NixOS, 20.09.3376.1ac507ba981 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(cmp): `""`
 - channels(root): `"nixos-20.09.3376.1ac507ba981"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120069
