From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mdns support for nss does not work when networkd is enabled
Date: Tue, 15 Sep 2020 15:49:24 +0000
Message-ID: <98050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98050
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Remote .local domains cannot be resolved when networkd is enabled

I noticed that `resolve` comes before `mdns_minimal` in the generated `nsswitch.conf`:
```
passwd:    files systemd
group:     files systemd
shadow:    files

hosts:     files mymachines resolve [!UNAVAIL=return] mdns_minimal [NOTFOUND=return] dns mdns myhostname
networks:  files

ethers:    files
services:  files
protocols: files
rpc:       files
```
while archwiki recommended putting `mdns_minimal` before `resolve`: https://wiki.archlinux.org/index.php/Avahi#Hostname_resolution

not sure if this is the cause

**To Reproduce**
Steps to reproduce the behavior:
1. enable `services.avahi.nssmdns`

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98050
