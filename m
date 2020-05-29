From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/network: error message from Address configuration pre-stop script when state file missing
Date: Fri, 29 May 2020 10:18:52 +0000
Message-ID: <89158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89158
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The following error are produced when shutting down my machine:
```
May 29 10:03:42 myhost 32a3y6dmv4fjqiw3csaf0m3fkyz1mdk0-unit-script-network-addresses-ens33-pre-stop[1839]: /nix/store/32a3y6dmv4fjqiw3csaf0m3fkyz1mdk0-unit-script-network-addresses-ens33-pre-stop: line 6: /run/nixos/network/routes/ens33: No such file or directory
May 29 10:03:42 myhost 32a3y6dmv4fjqiw3csaf0m3fkyz1mdk0-unit-script-network-addresses-ens33-pre-stop[1839]: /nix/store/32a3y6dmv4fjqiw3csaf0m3fkyz1mdk0-unit-script-network-addresses-ens33-pre-stop: line 13: /run/nixos/network/addresses/ens33: No such file or directory
```
**To Reproduce**
Steps to reproduce the behavior:
1. Do not set manually any IP addresses for a given interface (e.g.: because it it used in a bonding for example)
2. Reboot
3. Look at the logs of the previous boot (e.g.: `journalctl -u network-addresses-ens33.service -b -1`)

**Expected behavior**
There should be no logs indicating something is wrong while there is nothing wrong.

**Additional context**
As displayed below, the files are never created in the start script:
```
[root@myhost:~]# journalctl -u network-addresses-ens33.service -b -1
-- Logs begin at Fri 2020-05-29 08:13:28 UTC, end at Fri 2020-05-29 10:04:15 UTC. --
May 29 10:03:23 myhost systemd[1]: Starting Address configuration of ens33...
May 29 10:03:23 myhost systemd[1]: Started Address configuration of ens33.
May 29 10:03:42 myhost systemd[1]: Stopping Address configuration of ens33...
May 29 10:03:42 myhost 32a3y6dmv4fjqiw3csaf0m3fkyz1mdk0-unit-script-network-addresses-ens33-pre-stop[1839]: /nix/store/32a3y6dmv4fjqiw3csaf0m3fkyz1mdk0-unit-script-network-addresses-ens33-pre-stop: line 6: /run/nixos/network/routes/ens33: No such file or directory
May 29 10:03:42 myhost 32a3y6dmv4fjqiw3csaf0m3fkyz1mdk0-unit-script-network-addresses-ens33-pre-stop[1839]: /nix/store/32a3y6dmv4fjqiw3csaf0m3fkyz1mdk0-unit-script-network-addresses-ens33-pre-stop: line 13: /run/nixos/network/addresses/ens33: No such file or directory
May 29 10:03:42 myhost systemd[1]: network-addresses-ens33.service: Succeeded.
May 29 10:03:42 myhost systemd[1]: Stopped Address configuration of ens33.

[root@myhost:~]# systemctl cat network-addresses-ens33.service 
# /nix/store/7xiy060r4796ycxbb5rmjv89jjmmmjcb-unit-network-addresses-ens33.service/network-addresses-ens33.service
[Unit]
After=network-pre.target sys-subsystem-net-devices-ens33.device
Before=network-setup.service
BindsTo=sys-subsystem-net-devices-ens33.device
Description=Address configuration of ens33

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/l2i6n63zkc823rs9yhs8sny7wkmijnnv-glibc-locales-2.30/lib/locale/locale-archive"
Environment="PATH=/nix/store/qkmqwyli1mr26fzsk9sh5n1b7zxz4nxb-iproute2-5.5.0/bin:/nix/store/7g6ar24krh7vn66gvfwwv3nq9xsh5c6i-coreutils-8.31/bin:/nix/store/w9l2nmg6pclz944f33zg17bpgvq27f4f-findutils-4.7.0/bin:/nix/store/rdl0mdfawd3gyv45nml3n6iw134d2g8h-gnugrep-3.4/bin:/nix/store/5gqv9dn7yih5hsz5by9mxhf2384zjsza-gnus>
Environment="TZDIR=/nix/store/5dclw2cwpc032q52ga8i5mca35i9iyyr-tzdata-2019c/share/zoneinfo"


X-StopIfChanged=false
ExecStart=/nix/store/qh9vxcaynfpbsyc2rdglb6g90pr69dk9-unit-script-network-addresses-ens33-start 
ExecStop=/nix/store/32a3y6dmv4fjqiw3csaf0m3fkyz1mdk0-unit-script-network-addresses-ens33-pre-stop
RemainAfterExit=true
Type=oneshot


[root@myhost:~]# cat /nix/store/qh9vxcaynfpbsyc2rdglb6g90pr69dk9-unit-script-network-addresses-ens33-start
#! /nix/store/x7fr0bvnwvqvr3zg60di9jxvfwimcw7m-bash-4.4-p23/bin/bash -e
state="/run/nixos/network/addresses/ens33"
mkdir -p $(dirname "$state")



state="/run/nixos/network/routes/ens33"
mkdir -p $(dirname "$state")




[root@myhost:~]# cat /nix/store/32a3y6dmv4fjqiw3csaf0m3fkyz1mdk0-unit-script-network-addresses-ens33-pre-stop
#! /nix/store/x7fr0bvnwvqvr3zg60di9jxvfwimcw7m-bash-4.4-p23/bin/bash -e
state="/run/nixos/network/routes/ens33"
while read cidr; do
  echo -n "deleting route $cidr... "
  ip route del "$cidr" dev "ens33" >/dev/null 2>&1 && echo "done" || echo "failed"
done < "$state"
rm -f "$state"

state="/run/nixos/network/addresses/ens33"
while read cidr; do
  echo -n "deleting address $cidr... "
  ip addr del "$cidr" dev "ens33" >/dev/null 2>&1 && echo "done" || echo "failed"
done < "$state"
rm -f "$state"
```
**Notify maintainers**
@flokli @volth

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.43, NixOS, 20.03post-git (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:
  - nixox/networking
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89158
