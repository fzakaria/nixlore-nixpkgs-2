From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Are we doing something weird with XFS and overlay/remounts?
Date: Wed, 20 Oct 2021 18:36:19 +0000
Message-ID: <142394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142394
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Since a few days we are stumbling over and over into VMs that get stuck in an XFS code path and it's always exactly the same code path independent of the VM and it's always the nix-daemon - I wonder whether this might be related to the overlay mount and remounts.

I have seen one instance where it did recovery after hanging for 20 minutes, others were stuck for hours and needed a reboot (it was sufficient to reboot within the hypervisor, not restarting the hypervisor process).

I have already reported this with the kernel developers, but I'm wondering whether we can shed more light from the `nix-daemon` perspective:
https://bugzilla.kernel.org/show_bug.cgi?id=214767

### Steps To Reproduce

Not sure. We have seen it around 5 times within the last week with around 600 VMs.

Steps to reproduce the behavior:
1. I think running nixos-rebuild switch often enough (around once every 10 minutes for us)
2. wait
3. ...

### Expected behavior

Not getting infinitely blocked requests. ;)

### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.70, NixOS, 21.05.1547.645655c (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```
Note that this is a custom channel/overlay:
https://hydra.flyingcircus.io/build/104974

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- linux
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142394
