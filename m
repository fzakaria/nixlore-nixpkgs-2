From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VMware guest additions support for aarch64
Date: Sun, 28 Nov 2021 03:43:14 +0000
Message-ID: <147650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147650
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `virtualisation.vmware.guest.enable = true` option does not work on aarch64-linux due to https://github.com/NixOS/nixpkgs/blob/5d6a70c260cc0eae4ec096ae62e889ea2128b4c4/nixos/modules/virtualisation/vmware-guest.nix#L25-L28

See also https://discourse.nixos.org/t/vmware-guest-tools-on-aarch64-linux/16248.

It seems that the current issue is that `xorg.xf86inputvmmouse` does not build on aarch64-linux.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run NixOS on aarch64-linux.
2. Set the `virtualisation.vmware.guest.enable = true` option.
3. Observe the failure.

### Expected behavior
aarch64-linux support

### Screenshots
n/a

### Additional context
See also https://discourse.nixos.org/t/vmware-guest-tools-on-aarch64-linux/16248.

### Notify maintainers

@joamaki @anoever @kjeremy

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: aarch64-linux
- host os: Linux 5.10.81, NixOS, 21.05.4361.43bbfd4994c (Okapi)
- multi-user?: yes
- sandbox: yes
- version: nix-env (Nix) 2.3.16
- nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: xorg.xf86inputvmmouse
# a list of nixos modules affected by the problem
module: virtualisation.vmware.guest
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147650
