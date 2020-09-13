From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot.initrd.network.ssh.hostKeys cannot be types.str
Date: Sun, 13 Sep 2020 00:44:43 +0000
Message-ID: <97876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97876
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `ssh.hostKeys` option is given the type `types.listOf (types.either types.str types.path)`, but `types.str` does not work when passing the values to `boot.initrd.secrets` which expects `types.attrsOf (types.nullOr types.path)`.

**To Reproduce**
Steps to reproduce the behavior:
1. Set `boot.initrd.network.ssh.hostKeys` to `[ "/path/to/hostkey" ]`
2. Rebuild

**Expected behavior**
Strings should either be converted to path or not accepted at all.

**Additional context**
```
error: The option value `boot.initrd.secrets.../../secrets/machines/hostname/initrd/ssh_host_ed25519_key' in `/nix/store/02z7a8c44cmz7bf07ccxyx3v4finmszh-nixpkgs-src/nixos/modules/system/boot/initrd-ssh.nix' is not of type `null or path'.
```
**Notify maintainers**

@emilazy

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: boot.initrd.networking.ssh
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97876
