From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adding a ZFS ZPool to a system can drop you to an emergency shell unexpectedly
Date: Sun, 28 Nov 2021 23:06:54 +0000
Message-ID: <147783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147783
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

If you add a ZFS pool to an existing installation of NixOS, when you switch to that new state `nixos-rebuild switch`, after having added the ZPool to the `hardware-configuration.nix` (via the official tool to do so), it will drop you to an Emergency Shell without giving you information as to why (unless you've explicitly disabled it.)

The reason for this is because ZFS brings along a service called zfs-mount - which is fine on it's down, but when systemd then tries to mount the pool, it fails because it was already mounted. There's a couple of possible solutions to this, and I'm not sure which ones are preferred. My solution was to disable the `zfs-mount` service and let systemd handle mounting it.

I can see a couple reasonable solutions to this myself, but I don't know the full implications. We can either disable zfs-mount by default, assuming the user will add it to the hardware configuration, we could somehow tell zfs-mount not to mount it if it is in the hardware configuration, we could not automatically add zfs pools to hardware configuration (but this could cause issues if the pool is marked as a legacy mount, they wouldn't mount automatically from anywhere.). I'm not sure how any of these would affect a boot disk based on ZFS, as my root is currently EXT4.

### Steps To Reproduce
Steps to reproduce the behavior:
0. Add ZFS to your system that didn't previously use it
1. Create a ZPool
2. Add it to your `hardware-configuration.nix` using `nixos-generate-config`
3. Attempt to `nixos-rebuild switch` and be dropped to an Emergency shell without context as to what went wrong *(unless emergency shell is disabled)

### Expected behavior
An error is produced, along the lines of "Already Mounted", or no error but the zfs-mount service is disabled?

### Additional context
This is a super easy pitfall for someone who is just experimenting with zfs and it's not the easiest to figure out what's just gone wrong. Prior to this, I didn't know the service existed.

### Notify maintainers

I have no idea who to notify for this.
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.05.4381.3bea86e918d (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(krutonium): `"home-manager-21.11"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/147783
