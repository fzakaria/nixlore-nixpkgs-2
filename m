From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirtd.service is restarted when activating the system config?
Date: Thu, 09 Jul 2020 04:51:34 +0000
Message-ID: <92764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92764
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A no-op rebuild and activate of an already running system configuration results in a confusing message about a "new" unit being started (specifically, `libvirtd.service`)

```
+ sudo nix --experimental-features 'nix-command flakes' --pure-eval shell -vv /nix/store/nfvmnrbdi4ghv54dl7ylqvs778bhfmq3-nixos-system-xeep-20.09.git -c switch-to-configuration switch
activating the configuration...
setting up /etc...
reloading user units for cole...
setting up tmpfiles
the following new units were started: libvirtd.service
```

`libvirtd.service` was already running successfully, checking status ~~afterward indicates that it was infact killed and then restarted.~~ to me makes it look like it was stopped? and then started? But I don't see the usual stop message?


```
Jul 08 21:50:16 xeep systemd[1]: libvirtd.service: Succeeded.
Jul 08 21:48:16 xeep dnsmasq-dhcp[2711]: read /var/lib/libvirt/dnsmasq/default.hostsfile
Jul 08 21:48:16 xeep dnsmasq[2711]: read /var/lib/libvirt/dnsmasq/default.addnhosts - 0 addresses
Jul 08 21:48:16 xeep dnsmasq[2711]: read /etc/hosts - 4 addresses
Jul 08 21:48:16 xeep systemd[1]: Started Virtualization daemon.
Jul 08 21:48:16 xeep systemd[1]: Starting Virtualization daemon...
Jul 08 21:48:16 xeep systemd[1]: This usually indicates unclean termination of a previous run, or service implementation deficiencies.
Jul 08 21:48:16 xeep systemd[1]: libvirtd.service: Found left-over process 2712 (dnsmasq) in control group while starting unit. Ignoring.
Jul 08 21:48:16 xeep systemd[1]: This usually indicates unclean termination of a previous run, or service implementation deficiencies.
Jul 08 21:48:16 xeep systemd[1]: libvirtd.service: Found left-over process 2711 (dnsmasq) in control group while starting unit. Ignoring.
Jul 08 21:47:22 xeep systemd[1]: libvirtd.service: Succeeded.
Jul 08 21:45:22 xeep dnsmasq-dhcp[2711]: read /var/lib/libvirt/dnsmasq/default.hostsfile
Jul 08 21:45:22 xeep dnsmasq[2711]: read /var/lib/libvirt/dnsmasq/default.addnhosts - 0 addresses
Jul 08 21:45:22 xeep dnsmasq[2711]: read /etc/hosts - 4 addresses
Jul 08 21:45:22 xeep systemd[1]: Started Virtualization daemon.
Jul 08 21:45:22 xeep systemd[1]: Starting Virtualization daemon...

```

Do we know why?



**To Reproduce**
Steps to reproduce the behavior:
1. Activate a system config that enables libvirtd.
2. Activate it again

For some reason it restarts libvirtd. I  `systemctl cat`d before and after, the unit is the same...

**Expected behavior**
libvirtd.service is unchanged, and thus not restarted.


**Notify maintainers**


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: libvirtd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92764
