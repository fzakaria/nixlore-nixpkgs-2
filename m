From: "Xe" <Xe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cloud-init broken on unstable
Date: Wed, 30 Jun 2021 14:51:23 +0000
Message-ID: <128783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128783
X-GitHub-Login: Xe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

cloud-init is broken in nixos-unstable

**To Reproduce**
Steps to reproduce the behavior:

env NIX_PATH=nixpkgs=channel:nixos-unstable nix-shell -p nixos-generators --run nixos-generate -f qcow -c ./cloud-init-test.nix
```nix
# cloud-init.nix
{ ... }:

{
  services.cloud-init = {
    enable = true;
    ext4.enable = true;
  };
}
```
**Expected behavior**
The build to pull cloud-init from hydra and a qcow2 file gets produced

**Screenshots**
http://sprunge.us/pjgD0S

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.44, NixOS, 21.11pre297098.7e567a3d092 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [cloud-init]
# a list of nixos modules affected by the problem
module: [cloud-init]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128783
