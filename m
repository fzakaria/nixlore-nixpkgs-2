From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No way to define per-interface hostnames with networkd backend
Date: Fri, 19 Nov 2021 00:36:23 +0000
Message-ID: <146566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146566
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes it's necessary to send different hostnames when configuring different interfaces with DHCP.

`systemd-networkd` provides relevant options for network configuration: https://www.freedesktop.org/software/systemd/man/systemd.network.html#SendHostname=

Though current networkd backend does not support this option: https://github.com/NixOS/nixpkgs/blob/c1f515547109a7e1845120449676ba6aa9a78fe9/nixos/modules/tasks/network-interfaces-systemd.nix#L91

Scripting backend does not support `dhclient`, thus I can't use old good configuration like:

```
interface "bond-untrusted" {
send dhcp-client-identifier "vm-untrusted";
send host-name "vm-untrusted";
}
```


I've tried to configure `dhcpcd`, but seems like it's not working: 

```
networking.dhcpcd.enable = true;
networking.dhcpcd.extraConfig = ''
interface bond-untrusted
hostname_short vm-untrusted

interface bond-infra
hostname_short vm
'';
```

Could you help me please?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146566
