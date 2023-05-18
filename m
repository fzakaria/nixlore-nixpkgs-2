From: "caarlos0" <caarlos0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs installed on popos can't solve mdns domains
Date: Thu, 18 May 2023 15:33:09 +0000
Message-ID: <232893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232893
X-GitHub-Login: caarlos0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I'm using home-manager to install some packages and link the config files I need for my system. I haven't yet migrated to nixOS, so I apply the same config on my PopOS and on my mac.

On the PopOS machine, binaries from the nix store can't resolve mDNS domains. Quick demonstration:
```shell
carlos@darkstar ~ 2s
❯ which ping
/home/carlos/.nix-profile/bin/ping

carlos@darkstar ~
❯ ping nas.local
ping: unknown host

carlos@darkstar ~
❯ /bin/ping nas.local
PING nas.local (192.168.1.142) 56(84) bytes of data.
64 bytes from nas.localdomain (192.168.1.142): icmp_seq=1 ttl=64 time=0.142 ms
64 bytes from nas.localdomain (192.168.1.142): icmp_seq=2 ttl=64 time=0.153 ms
^C
--- nas.local ping statistics ---
2 packets transmitted, 2 received, 0% packet loss, time 1006ms
rtt min/avg/max/mdev = 0.142/0.147/0.153/0.005 ms

carlos@darkstar ~ 2s
❯
```
The same thing happens with all binaries I tested that come from `inetutils` and from `openssh`.

On macOS, they all work fine.

**Steps To Reproduce**

1. `nix-shell -p inetutils`
2. `ping <domain>.local`
3. See error

**Expected behavior**

It should resolve using avahi.

**`nix-env --version` output**
```
nix-env (Nix) 2.13.3
```
**Additional context**

If I install avahi too, avahi from nix **does** resolve the local domains. Binaries still don't though:
```
carlos@darkstar ~
❯ nix-shell -p avahi inetutils

[nix-shell:~]$ which ping avahi-resolve-host-name
/nix/store/ibjz09sjiml1rqxziczlh1wp1aanpfbf-inetutils-2.4/bin/ping
/nix/store/7q249g03nxdhrds9vakcijk7x8li529g-avahi-0.8/bin/avahi-resolve-host-name

[nix-shell:~]$ ping nas.local
ping: unknown host

[nix-shell:~]$ avahi-resolve-host-name -4 nas.local
nas.local       192.168.1.142

[nix-shell:~]$
```
If it helps, the repo with all my configs: [dotfiles.nix](https://github.com/caarlos0/dotfiles.nix).

I'm also fairly new to nix, and I might be doing something stupid, please forgive me for the noise if that's the case. Thank you!

**Priorities**

Add :+1: to [issues you find important](https://github.com/NixOS/nix/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232893
