From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirt hooks run without bash context
Date: Tue, 22 Sep 2020 07:31:39 +0000
Message-ID: <98448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98448
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
This bug is partially related to #51152, in that a declarative method of adding the hooks would solve this.

Hooks (eg `/var/lib/libvirt/hooks/qemu`) normally start with `#!/usr/bin/env bash`.
It seems this isn't valid within the libvirt context and causes the hook execution - and therefore the vm - to fail.

Instead I have had to work around this by using `#!/run/current-system/sw/bin/bash`.

**To Reproduce**
Steps to reproduce the behavior:
1. Copy hook script from here https://github.com/PassthroughPOST/VFIO-Tools/blob/master/libvirt_hooks/qemu to /var/lib/libvirt/hooks/qemu
2. sudo systemctl restart libvirtd.service
2. Run a VM
3. VM fails with an error

**Expected behavior**
VM starts without error

**Screenshots**
![image](https://user-images.githubusercontent.com/1239156/93854383-fcb48780-fcf8-11ea-9bfe-90dc264f31c1.png)

**Additional context**

* Using `#!/usr/bin/env bash` does not fix the issue
* Using `#!/run/current-system/sw/bin/bash` **does** fix the issue.

This also applies to all hook scripts that are in turn executed by the hook itself.
Eg. `qemu.d/<vm>/prepare/begin/start.sh`.

**Notify maintainers**
@fpletz

**Metadata**
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.62, NixOS, 20.03.2913.4bd1938e03e (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"home-manager-20.03, nixos-20.03.2913.4bd1938e03e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: libvirt
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98448
