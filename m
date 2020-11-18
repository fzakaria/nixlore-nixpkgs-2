From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dnsmasq stuck after port scan
Date: Wed, 18 Nov 2020 16:01:46 +0000
Message-ID: <104181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104181
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When i have dnsmasq installed on a Raspberry Pi 4 (AARCH64) and do a port scan, it get stuck and consumes 100% CPU forever.

I noticed that when scanning with openvas, but it is also reproducible with nmap.

**To Reproduce**
Steps to reproduce the behavior:
1. Have a Raspberry Pi 4 with NixOS (maybe any other aarch64 will do)
2. Setup dnsmasq
```
  services.resolved.enable = false; # use dnsmasq instead
  services.dnsmasq = {
    enable = true;
    resolveLocalQueries = true;
    servers = [ "9.9.9.9" "149.112.112.112" ]; # use https://quad9.net/
  };
```
3. Do a "Intense Scan" with nmap

`nix run nixpkgs.nmap-graphical -c zenmap`

It don't happen with a "Regular Scan" or "Quick Scan".

But even there, you see process activity with strace for 2 minutes after the scan has finished. With the "Intense Scan" it never stops. That activity produces 100% CPU load.

I can't remember having the same behavior with x86-64, but i haven't tried with NixOS 20.09 there.

So maybe it's a NixOS 20.09 problem, or aarch64.

Here is the strace log: https://gist.github.com/davidak/2b41a2301ad1b0e9e4556ef96c28e44c

The process is marked as defunct:
```
dnsmasq  12800 35.6  0.3  17020 12752 ?        Rs   00:01 316:29 /nix/store/k5hx65wkvq7qgbjfdclx9l0cp1wmgzps-dnsmasq-2.82/bin/dnsmasq -k --enable-dbus --user=dnsmasq -C /nix/store/4h3aq40g5qnxx6cgqbmm2mdj1r56ifrq-dnsmasq.conf
dnsmasq   5713  0.0  0.0      0     0 ?        Z    14:48   0:00  \_ [dnsmasq] <defunct>
```
It might be an issue upstream has to fix.

**Expected behavior**
dnsmasq answers the requests and don't do anything further

**Screenshots**
![Screenshot from 2020-11-18 16-56-47](https://user-images.githubusercontent.com/91113/99554059-14d61980-29bf-11eb-8205-0c0e03096b0a.png)

The program is not detected correctly, so nmap probably never got the banner.

**Additional context**
It's the first time i disabled IPv6 on NixOS, but that probably don't cause such issues.

**Notify maintainers**
@fpletz @globin

**Metadata**
 - system: `"aarch64-linux"`
 - host os: `Linux 4.19.118, NixOS, 20.09.1721.896270d629e (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09.1721.896270d629e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: dnsmasq
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104181
