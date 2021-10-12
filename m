From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unbootable system when /boot partition fills up during rebuild
Date: Tue, 12 Oct 2021 19:08:15 +0000
Message-ID: <141399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141399
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using `systemd-boot` and `/boot` is not large enough to hold all initrds and kernel images for the available system generations, `nixos-rebuild` results in an unbootable system with no boot loader entries.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `systemd-boot` in the NixOS configuration.
2. Ensure there are enough system generations with unique kernel versions in `/nix/var/nix/profiles/` to fill up the `/boot` partition.
3. Run `nixos-rebuild switch` or `nixos-rebuild boot`.
4. Reboot. The only available entry is `Reboot to Firmware Interface` with no ability to boot into any system generation.

### Expected behavior
`nixos-rebuild` should fail if the boot partition runs out of space while generating boot images.

### Notify maintainers

@Mic92 (name was prominent in systemd-boot-builder.py history)

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.10, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - nixpkgs: `/nix/store/fjdfm9jz85sr5a8fnmp4d10i1cf95ncp-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141399
