From: "drperceptron" <drperceptron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild for nixos-21.11: `boot.kernel.sysctl.net.core.rmem_max` is defined multiple times
Date: Tue, 21 Dec 2021 06:49:52 +0000
Message-ID: <151512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151512
X-GitHub-Login: drperceptron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cannot build `nixos-21.11` if both `services.ipfs.enable` and `services.transmission.enable`.

### Steps To Reproduce
1. `configuration.nix`:
```
{ config, pkgs, lib, ... }:

{
  boot.loader.grub.device = "nodev";
  fileSystems."/".device = "/dev/null";
  services.ipfs.enable = true;
  services.transmission.enable = true;
}
```
2. Add `nixos-21.11` channel:
```
nix-channel --add https://nixos.org/channels/nixos-21.11 nixos
nix-channel --update
```
3. Build: `NIXOS_CONFIG=$(pwd)/configuration.nix nixos-rebuild dry-build`. Fails with error:
```
error: The unique option `boot.kernel.sysctl.net.core.rmem_max' is defined multiple times. Definition values:
- In `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/torrent/transmission.nix': "4194304"
- In `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/network-filesystems/ipfs.nix': 2500000
(use '--show-trace' to show detailed location information)
```

### Expected behavior
NixOS builds without error.

### Notify maintainers
@ju1m (transmission), ipfs has no maintainers listed

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.84, NixOS, 21.05.4547.2949ed36539 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(asdf): `""`
 - channels(root): `"nixos-21.11.334625.86453059bf8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: ipfs transmission
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151512
