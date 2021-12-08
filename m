From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syslog.target is deprecated
Date: Wed, 08 Dec 2021 21:44:48 +0000
Message-ID: <149721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149721
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Issue description
Some NixOS modules refer to `syslog.target`, which was removed in systemd v198 [[1]](https://github.com/systemd/systemd/blob/6aa8d43ade72e24c9426e604f7fc4b7582b9db7c/NEWS). It should be safe to remove this as systemd will ensure logging is available before a service is started [[2]](https://opensuse-packaging.opensuse.narkive.com/MepYnewS/reminder-for-systemd-services-do-not-use-syslog-target-anymore). Future modules referencing `syslog.target` should be avoided.

Affected modules (generated with `rg -l "syslog.target" nixos/modules | sed "s|nixos/modules/|- [ ] |g"`):
- [x] services/system/cloud-init.nix
- [x] services/web-apps/invidious.nix
- [x] services/networking/adguardhome.nix
- [x] services/networking/connman.nix
- [x] services/networking/eternal-terminal.nix
- [x] services/misc/mbpfan.nix
- [x] services/misc/nitter.nix
- [x] services/network-filesystems/openafs/server.nix
- [x] services/network-filesystems/glusterfs.nix
- [x] services/networking/keepalived/default.nix
- [x] services/hardware/spacenavd.nix
- [x] services/hardware/rasdaemon.nix
- [x] services/security/aesmd.nix

### Notify maintainers
@pingiun (eternal-terminal) @evils (rasdaemon)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/149721
