From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No internet via IPv6 in containers
Date: Fri, 28 Aug 2020 20:44:39 +0000
Message-ID: <96566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96566
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When configuring a NixOS container with
```ǹix
privateNetwork = true;
hostAddress = "192.168...";
localAddress = "192.168...";
```
getting IPv4 internet is no problem. Changing it to something like
```nix
privateNetwork = true;
hostAddress6 = "fc00::1";
localAddress6 = "fc00::2";
```
doesn't give IPv6 internet:
```
➜  ~ ping openvpnv6.ffm.portunity.de
PING openvpnv6.ffm.portunity.de(openvpnv6-tp1.portunity.de (2a02:a00:f::2:2)) 56 data bytes
64 bytes from openvpnv6-tp1.portunity.de (2a02:a00:f::2:2): icmp_seq=1 ttl=57 time=67.2 ms
64 bytes from openvpnv6-tp1.portunity.de (2a02:a00:f::2:2): icmp_seq=2 ttl=57 time=61.0 ms
64 bytes from openvpnv6-tp1.portunity.de (2a02:a00:f::2:2): icmp_seq=3 ttl=57 time=66.9 ms
64 bytes from openvpnv6-tp1.portunity.de (2a02:a00:f::2:2): icmp_seq=4 ttl=57 time=49.9 ms
64 bytes from openvpnv6-tp1.portunity.de (2a02:a00:f::2:2): icmp_seq=5 ttl=57 time=59.5 ms
^C
--- openvpnv6.ffm.portunity.de ping statistics ---
5 packets transmitted, 5 received, 0% packet loss, time 4005ms
rtt min/avg/max/mdev = 49.870/60.866/67.183/6.303 ms
➜  ~ sudo nixos-container root-login gitlab
[sudo] password for malte: 

[root@gitlab:~]# ping openvpnv6.ffm.portunity.de
ping: openvpnv6.ffm.portunity.de: Name or service not known

[root@gitlab:~]# ping 2a02:a00:f::2:2
PING 2a02:a00:f::2:2(2a02:a00:f::2:2) 56 data bytes
^C
--- 2a02:a00:f::2:2 ping statistics ---
6 packets transmitted, 0 received, 100% packet loss, time 5127ms
```
I have the following in my host config:
```nix
networking.nat.enable = true;
networking.nat.internalInterfaces = [ "ve-+" ];
networking.nat.externalInterface = "wlan0";
networking.networkmanager.unmanaged = [ "interface-name:ve-*" ];
```

**Metadata**
```
 - system: `"aarch64-linux"`
 - host os: `Linux 4.19.118, NixOS, 20.09pre239053.1e3f09feaa5 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre239053.1e3f09feaa5, home-manager"`
 - channels(malte): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- nixos-containers
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96566
