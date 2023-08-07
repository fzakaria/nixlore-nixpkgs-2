From: "hlandau" <hlandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox automated install functionality doesn't work
Date: Mon, 07 Aug 2023 20:00:34 +0000
Message-ID: <247807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247807
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

VirtualBox 7.0 offers to automate the installation of popular OSes like Debian.
If you try to use this functionality on NixOS, the following error is given:

```
Failed to run unattended guest installation.
Failed to open /nix/store/3dsmf4vv2pid5hwszih5aycv3m4k0ghv-virtualbox-7.0.8/share/virtualbox/UnattendedTemplates/debian_preseed.cfg' (VERR_FILE_NOT_FOUND).

Result Code: | VBOX_E_OBJECT_NOT_FOUND (0X80BB0001)
-- | --
Component: | UnattendedWrap
Interface: | IUnattended {6f89464f-7773-436a-a4df-592e4e537fa0}
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run VirtualBox
2. Click New
3.Type name: 'debian', select a debian netinst ISO as 'ISO Image'
4. Click through the wizard accepting default values

### Expected behavior
The unattended install functionality should work properly. The necessary install script template files appear to be missing from the build.

### Notify maintainers

@svanderburg

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.41, NixOS, 23.05 (Stoat), 23.05.2478.bd836ac5e5a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Thanks for maintaining the VirtualBox package.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247807
