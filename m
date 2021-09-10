From: "elmarsto" <elmarsto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: enp5s0 became eth0 with no warning after kernel version bump; network config disrupted
Date: Fri, 10 Sep 2021 20:18:01 +0000
Message-ID: <137316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137316
X-GitHub-Login: elmarsto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Problem

After a kernel version bump, it appears that enp5s0 became eth0 with no warning. This caused my network configuration to cease to function. 

I fixed the problem by booting into the generation immediately before the kernel version bump, and then `nixos-rebuild switch` to give me the niceties of my current config. Of course, the bug will return when I reboot.

# Steps to reproduce

- uncertain; it may only affect some NICs; I have not yet grepped the kernel changelog to find out what, exactly, changed, or why.


# Additional context
 - We've been here before; see https://github.com/NixOS/nixpkgs/issues/71086
 - My sense is that linux kernel naming scheme has become volatile, and that interface names are no longer a reliable way of picking out specific NICs


# Suggested Fix
    Allow referring to network interfaces (in configuration.nix) by MAC address. Something along the lines of:

networking.interfacesByMac."AA:BB:CC:DD:EE:FF:00" = {
 ipv4.addresses = [....]
}

would also need to be able to refer by MAC address in e.g. networking.firewall.interfaces, and everywhere else (networkmanager.unmanaged, etc.)

This would be substantially more stable for config, given how mutable linux kernel ethernet interface naming scheme has become



### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.61, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(lattice): `"nixos-21.05.2987.fd6dba47199, unstable-21.11pre313466.bc06c93905f"`
 - channels(root): `"nixos-21.11pre313614.09cd65b33c5, nixos-unstable, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137316
