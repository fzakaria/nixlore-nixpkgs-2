From: "datMaffin" <datMaffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virtual console font when hidpi is set to true gets reset to small default
Date: Mon, 31 May 2021 17:21:16 +0000
Message-ID: <125109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125109
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

A recent update/change seems to have broken the `hardware.video.hidpi.enable = lib.mkDefault true;` setting.
Specifically the change of increasing the font size in the virtual console, seems to reset itself during boot.

**To Reproduce**
Steps to reproduce the behavior:
1. use `hardware.video.hidpi.enable = lib.mkDefault true;` on current unstable
2. check the font size by looking at a tty

It may be specific to the GPU and driver.
I use a radeon RX 570 (and no integrated graphics).

**Expected behavior**
Font size should be increased in the virtual Linux console (ttys).

**Additional context**
I suspect that the ArchWiki describes the problem https://wiki.archlinux.org/title/Linux_console:
"If the fonts appear to not change on boot, or change only temporarily, it is most likely that they got reset when graphics driver was initialized and console was switched to framebuffer. To avoid this, load your graphics driver earlier. See for example Kernel mode setting#Early KMS start, [3] or other ways to setup your framebuffer before /etc/vconsole.conf is applied. "

It was possible to fix the issue by setting `boot.initrd.kernelModules = [ "amdgpu" ];` in my `hardware-configuration.nix`.
(This also improved the quality of text during startup significantly.)

**Notify maintainers**
@Mic92

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.05pre291103.d42cd445dde (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-21.05pre291103.d42cd445dde"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
same behavior on current unstable:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.40, NixOS, 21.11pre292748.6933d068c5d (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-21.11pre292748.6933d068c5d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125109
