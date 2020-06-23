From: "yugawara" <yugawara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wake-On-Lan won't work, after poweroff
Date: Tue, 23 Jun 2020 12:14:26 +0000
Message-ID: <91352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91352
X-GitHub-Login: yugawara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
In **/etc/nixos/configuration.nix**
`services.wakeonlan.interfaces = [ { interface = "enp4s0"; method = "magicpacket"; }] ;`
can be specified but only works as intended after **pm-suspend** command.
My main use case for Wake-On-Lan is after **poweroff** and for this, the command is ineffective.

**To Reproduce**
As described above.

**Expected behavior**
Wake-On-Lan should work not only after **suspend**, but also for **poweroff**.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
I am using below lines in my **/etc/nixos/configuration.nix** to work around this issue.
```
services.cron.enable = true;
services.cron.systemCronJobs = ["@reboot root ${pkgs.ethtool}/sbin/ethtool -s enp4s0 wol g"];
```
**Notify maintainers**

**Metadata**
```
[yasu@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.46, NixOS, 20.03.2262.2b417708c28 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2262.2b417708c28, home-manager"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/91352
