From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grub (2) seems to not support zstd compressed kernel
Date: Tue, 15 Aug 2023 16:25:14 +0000
Message-ID: <249357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249357
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It appears that grub (version 1 or 2) doesn't support zstd-compressed kernels.  I'm using a tornadoVPS host, and upgrading it to 21.05 (yes, I'm catching up on some long-needed upgrades) is failing to boot a new kernel.  I have trouble believing this has been an issue for over two years, but AFAICT grub's support for zstd is limited to btrfs, not kernel compression (e.g., searching [grub's changelog](https://fossies.org/linux/grub/ChangeLog) for zstd doesn't turn much up).

I can presumably fix this by manually configuring my kernel to use xz instead of zstd (which is now three hours into the build on my tiny VPS...), but this seems like it should be easy to address by extending [the existing xz/zstd logic](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/common-config.nix#L824) to take into account if grub is being used.

Using "grub-2.06-1-amd64":
```
error: not xen image.
error: you need to load the kernel first.
```
Using "pv-grub-x86_64" (identifying itself as grub 0.97):
```
xc: error: panic: xc_dom_bzimageloader.c:775: xc_dom_probe_bzimage_kernel: unknown compression format: Invalid kernel
xc: error: panic: xc_dom_core.c:693: xc_dom_find_loader: no loader found: Invalid kernel
xc_dom_parse_image returned -1
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to boot a default nixos 21.05 kernel on Xen (via TornadoVPS or another provider, or a local Xen install), or presumably, just using grub.
2. Note that the kernel fails to boot as noted above

I would be willing to set up a nix-vm to demo this, but it seems like pretty clear-cut issue, so I haven't spent that time.

### Expected behavior
A successful boot using the stock NixOS kernel.

### Additional context
Please tell me that I'm an idiot and doing it wrong, and grub2 can in fact boot zstd-compressed kernels.  I would much prefer that to be the case, but a couple hours of fiddling and researching has led me to conclude the opposite.

I'm testing on 21.05, since I'm gradually upgrading from a 20.05 system to try to avoid exploding too much at once.  But as I noted, the xz/zstd logic looks like it would still do the same thing now, so I'm assuming this is still an issue.  In a week or two I'll hopefully be upgraded to 23.05 and can confirm this is still an issue.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Two versions here; the first is booting into an older kernel that's not zstd compressed; the newer is after a `nixos-rebuild switch` to get to the 21.05 install I'm trying to run.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.84, NixOS, 20.03.3330.1db42b7fe38 (Markhor)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-21.05.4737.022caabb5f2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.84, NixOS, 20.03.3330.1db42b7fe38 (Markhor)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-21.05.4737.022caabb5f2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249357
