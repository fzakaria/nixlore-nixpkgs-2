From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos vm ignores additionall filesystems
Date: Thu, 11 Feb 2021 09:52:44 +0000
Message-ID: <112742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112742
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1.
```
(import <nixpkgs/nixos> {
  configuration = ({ ... }: {
    users.users.root.password = "";

    services.getty.autologinUser = "root";

    virtualisation.qemu.options = [
      "-virtfs local,path=/home,security_model=none,mount_tag=testmount"
    ];

    fileSystems."/testmount" =
      { device = "testmount";
        fsType = "9p";
        options = [ "trans=virtio" "version=9p2000.L" ];
        neededForBoot = true;
      };
  });
}).vm
```
2. nix-build
3. result/bin/run-nixos-vm
4. ls /testmount # will fail

**Expected behavior**
/testmount should exist and be mounted

**Additional context**
/testmount is not even mentioned in /etc/fstab

possibly the mkVMOverride on the whole fileSystems attrset is causing this

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.96, NixOS, 21.03pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `"nixos-21.03pre268835.8c8731330b5, nixpkgs, solaros"`
 - channels(maciej): `"nixpkgs, solaros"`
 - nixpkgs: `/home/maciej/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112742
