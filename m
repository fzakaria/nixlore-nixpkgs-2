From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS fails to build with latest kernel
Date: Thu, 25 Jun 2020 18:45:09 +0000
Message-ID: <91509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91509
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On 20.03, `linuxPackages_latest` now installs Linux 5.7. The available version of ZFS (0.8.3) as well as the latest version (0.8.4, available on the unstable channel) only support Linux 5.6, so upgrades currently fail when using ZFS and the latest kernel. It’s not the worst behavior since the error message basically states that ZFS only supports  <= 5.6, but it took me a bit of digging to figure out why my upgrade is failing on the stable NixOS. Is it possible to handle such incompatibilities in a cleaner way?

**To Reproduce**
Steps to reproduce the behavior:
1. set `boot.supportedFilesystems = [ "zfs" ];`
2. set `boot.kernelPackages = pkgs.linuxPackages_latest;`
3. upgrade to new configuration

**Expected behavior**
Perhaps an error message when Nix is reading the configuration?

**Additional context**
It looks like there have been [similar issues](https://github.com/NixOS/nixpkgs/issues/59770) before, though that was using unstable ZFS.

**Metadata**
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.18, NixOS, 20.03.2349.6460602eec5 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(mfsch): `"nixpkgs-20.09pre231837.2cd2e7267e5"`
 - channels(root): `"nixos-20.03.2349.6460602eec5"`
 - nixpkgs: `/home/mfsch/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91509
