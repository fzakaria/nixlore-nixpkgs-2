From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No way to instantiate systemd template units
Date: Thu, 31 Dec 2020 15:15:28 +0000
Message-ID: <108054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108054
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Systemd has the notion of template units, e.g. `systemd-nspawn@.service` is such a unit.  These template units contain common configuration that is suppose to be shared among all instances of this template.  For example on a typical Linux distribution it would be possible to instantiate the aforementioned unit for a particular machine
```console
[root@arch] # systemctl enable systemd-nspawn@archlinux.service
Created symlink /etc/systemd/system/machines.target.wants/systemd-nspawn@archlinux.service → /etc/systemd/system/systemd-nspawn@.service.
```
Something similar is currently not possible on NixOS.  Trying to use
```nix
{
  systemd.services."systemd-nspawn@archlinux".enable = true;
}
```
will create an entirely new unit from scratch, completely ignoring the existence of the template `systemd-nspawn@.service`.  Even worse, because `/etc/systemd/system` links into the read-only Nix store, it's not even possible to instantiate the template in a stateful manner:
```console
[root@nixos] # systemctl enable systemd-nspawn@archlinux.service
Failed to enable unit: Unit file /etc/systemd/system/machines.target.wants/systemd-nspawn@archlinux.service does not exis.
```
**To Reproduce**
Steps to reproduce the behavior:
1. Add `systemd.services."systemd-nspawn@archlinux".enable = true;` to `/etc/nixos/configuration.nix`.
2. Rebuild
3. Compare the output of `systemctl cat systemd-nspawn@.service` and `systemctl cat systemd-nspawn@archlinux.service` and see that they have nothing to do with each other.

**Expected behavior**
Template units are a powerful concept of systemd and it would be beneficial if NixOS users could take advantage of it.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

The `systemd` module doesn't have a maintainer field, so I'm pinging the `systemd` package maintainers: @andir @eelco @flokli

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.16, NixOS, 20.09.2405.e065200fc90 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - nixpkgs: `/etc/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: systemd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108054
