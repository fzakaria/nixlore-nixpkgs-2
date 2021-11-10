From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken kernels cannot be "unbroken" with overlays.
Date: Wed, 10 Nov 2021 04:40:23 +0000
Message-ID: <145307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145307
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
sudo nixos-rebuild switch
building Nix...
building the system configuration...
error: 
Failed assertions:
- CONFIG_DEVTMPFS is not enabled!
- CONFIG_CGROUPS is not enabled!
- CONFIG_INOTIFY_USER is not enabled!
- CONFIG_SIGNALFD is not enabled!
- CONFIG_TIMERFD is not enabled!
- CONFIG_EPOLL is not enabled!
- CONFIG_NET is not enabled!
- CONFIG_SYSFS is not enabled!
- CONFIG_PROC_FS is not enabled!
- CONFIG_FHANDLE is not enabled!
- CONFIG_CRYPTO_USER_API_HASH is not enabled!
- CONFIG_CRYPTO_HMAC is not enabled!
- CONFIG_CRYPTO_SHA256 is not enabled!
- CONFIG_DMIID is not enabled!
- CONFIG_AUTOFS4_FS is not enabled!
- CONFIG_TMPFS_POSIX_ACL is not enabled!
- CONFIG_TMPFS_XATTR is not enabled!
- CONFIG_SECCOMP is not enabled!
- CONFIG_TMPFS is not yes!
- CONFIG_BLK_DEV_INITRD is not yes!
- CONFIG_EFI_STUB is not yes!
- CONFIG_BINFMT_ELF is not yes!
- CONFIG_UNIX is not enabled!
- CONFIG_INOTIFY_USER is not yes!
- CONFIG_NET is not yes!
- CONFIG_SWAP is not yes!
- Option driSupport32Bit requires a kernel that supports 32bit emulation
(use '--show-trace' to show detailed location information)

```
Note for some reason nixpkgs hasn't been updated:
```
nix-repl> pkgs = (import <nixos> {})
nix-repl> pkgs.linux_5_15
error: attribute 'linux_5_15' missing, at (string):1:1
```
### Expected behavior
succeeds in building like 21.05

### Notify maintainers

I don't know who to contact.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m" 
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/dsfb56vgbbgasffh2whnc6xyz068iy5h-nix-info
copying path '/nix/store/dsfb56vgbbgasffh2whnc6xyz068iy5h-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.19, NixOS, 21.05.3964.6c0c3014634 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(daniel): `""`
 - channels(root): `"nixos-21.11pre328987.c935f5e0add, nixos-unstable, nixpkgs-master"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: hardware.opengl
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145307
