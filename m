From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sslh depends on nscd
Date: Sun, 29 Nov 2020 10:50:37 +0000
Message-ID: <105353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105353
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since 20.09, sslh runs as a DynamicUser but its iptables require the username to resolve. If nscd and sslh are restarted as the same time (happens on system update) nscd is not ready and the username does not resolve, and sslh fails.

```
Nov 29 05:39:19 blitiri sslh-pre-start[22263]: iptables v1.8.5 (legacy): owner: Bad value for "--uid-owner" option: "sslh"
Nov 29 05:39:19 blitiri sslh-pre-start[22263]: Try `iptables -h' or 'iptables --help' for more information.
Nov 29 05:39:19 blitiri systemd[1]: sslh.service: Control process exited, code=exited, status=2/INVALIDARGUMENT
Nov 29 05:39:20 blitiri sslh-post-stop[22290]: iptables v1.8.5 (legacy): owner: Bad value for "--uid-owner" option: "sslh"
Nov 29 05:39:20 blitiri sslh-post-stop[22290]: Try `iptables -h' or 'iptables --help' for more information.
Nov 29 05:39:20 blitiri systemd[1]: sslh.service: Control process exited, code=exited, status=2/INVALIDARGUMENT
Nov 29 05:39:20 blitiri systemd[1]: sslh.service: Failed with result 'exit-code'.
Nov 29 05:39:21 blitiri systemd[1]: sslh.service: Scheduled restart job, restart counter is at 1.
Nov 29 05:39:31 blitiri nscd[22139]: 22139 monitoring file `/etc/passwd` (1)
Nov 29 05:39:31 blitiri nscd[22139]: 22139 monitoring directory `/etc` (2)
Nov 29 05:39:31 blitiri nscd[22139]: 22139 monitoring file `/etc/group` (3)
Nov 29 05:39:31 blitiri nscd[22139]: 22139 monitoring directory `/etc` (2)
Nov 29 05:39:31 blitiri sslh-pre-start[22545]: RTNETLINK answers: File exists
Nov 29 05:39:31 blitiri systemd[1]: sslh.service: Control process exited, code=exited, status=2/INVALIDARGUMENT
Nov 29 05:39:31 blitiri systemd[1]: sslh.service: Failed with result 'exit-code'.
Nov 29 05:39:31 blitiri nscd[22139]: 22139 monitoring file `/etc/passwd` (1)
Nov 29 05:39:31 blitiri nscd[22139]: 22139 monitoring directory `/etc` (2)
Nov 29 05:39:31 blitiri nscd[22139]: 22139 monitoring file `/etc/group` (3)
Nov 29 05:39:31 blitiri nscd[22139]: 22139 monitoring directory `/etc` (2)
Nov 29 05:39:31 blitiri nixos-upgrade-start[21772]: Job for sslh.service failed because the control process exited with error code.
Nov 29 05:39:31 blitiri nixos-upgrade-start[21772]: See "systemctl status sslh.service" and "journalctl -xe" for details.
Nov 29 05:39:32 blitiri systemd[1]: sslh.service: Scheduled restart job, restart counter is at 2.
Nov 29 05:39:32 blitiri nscd[22139]: 22139 monitoring file `/etc/passwd` (1)
Nov 29 05:39:32 blitiri nscd[22139]: 22139 monitoring directory `/etc` (2)
Nov 29 05:39:32 blitiri nscd[22139]: 22139 monitoring file `/etc/group` (3)
Nov 29 05:39:32 blitiri nscd[22139]: 22139 monitoring directory `/etc` (2)
Nov 29 05:39:34 blitiri sslh[22586]: sslh-fork v1.21c started
Nov 29 05:39:34 blitiri sslh[22586]: sslh-fork v1.21c started
```

**To Reproduce**
(Untested):
enable sslh with `services.sslh.transparent = true`
restart sslh and nscd at the same time

**Expected behavior**
sslh starts successfully on the first try

I'll open a PR shortly

**Notify maintainers**

@fpletz @koral

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.18, NixOS, 20.09.2090.e111e9d4c05 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2090.e111e9d4c05, nixos-unstable-21.03pre246543.24c9b05ac53"`
 - channels(symphorien): `"home-manager-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: sslh
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105353
