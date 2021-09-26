From: "nfroger" <nfroger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wg-quick doesn't work with systemd-resolved
Date: Sun, 26 Sep 2021 10:41:43 +0000
Message-ID: <139526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139526
X-GitHub-Login: nfroger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If using systemd-resolved and using DNS in a Wireguard config, wg-quick will fail to add the DNS server because it uses the ``resolvconf`` command to do so. Because systemd-resolved overrides the ``resolvconf`` command with its own implementation and wg-quick calls the openresolv version of ``resolvconf``, applying a Wireguard config fails.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable systemd-resolved with ``services.resolved.enable = true;``
2. Run ``wg-quick up {path to config}`` with a Wireguard config file with a DNS entry

### Expected behavior
wg-quick is supposed to call systemd-resolved's ``resolvconf`` command instead of openresolv's when systemd-resolved is enabled.

### Notify maintainers

@elseym @ericsagnes @mic92 @zx2c4 @globin @ma27 @d-xo

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.66, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210908_3c56f62`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/139526
