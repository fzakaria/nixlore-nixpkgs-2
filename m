From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jool fails to reload, can't reload
Date: Mon, 28 Aug 2023 11:37:51 +0000
Message-ID: <251954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251954
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

While pushing a new closure with a new systemd version, the actiation script tried to reload the jool.service, because it has `X-ReloadIfChanged=true` set.
```
reloading the following units: dbus.service, jool-nat64.service, nftables.service, reload-systemd-vconsole-setup.service
Failed to reload jool-nat64.service: Job type reload is not applicable for unit jool-nat64.service.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Make a change to the jool systemd unit
2. Deploy

### Expected behavior
If the service does not support reload, I don't think I want it to restart either, given that production traffic will be disrupted.

### Notify maintainers
@rnhmjoj

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.46, NixOS, 23.11 (Tapir), 23.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos-22.05.851.dab6df51387"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251954
