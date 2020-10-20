From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cinnamon: Screenbrightness change does not work
Date: Tue, 20 Oct 2020 08:23:05 +0000
Message-ID: <101128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101128
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

In the Cinnmaon desktop manager, changing the screen brightness does not work. This is not a hardware support issue, `light -S 40` __does work__.

**To Reproduce**
Steps to reproduce the behavior:
1. Start Cinnamon DE
2. Press the brightness down/up key
3. Observe no change in screen brightness

**Expected behavior**
Screen brightness changes, and maybe a nice popup which tells me what is happening (similar to the volume popup)?

**Additional context**
Worth noting is, that I found this in my session logs:
```
$ journalctl _UID=$UID
Oct 20 10:13:23 zornpad .csd-media-keys[2394]: Failed to get old screen percentage: GDBus.Error:org.gtk.GDBus.UnmappedGError.Quark._g_2dexec_2derror_2dquark.Code8: Failed to execute child process “/run/current-system/sw/bin/cinnamon-settings-daemon/csd-backlight-helper” (No such file or directory)
```
Indeed, in the `cinnamon.cinnamon-settings-daemon` package quite a lot of relevant binaries seem to reside in `libexec`, not in `bin`.

**Notify maintainers**
@worldofpeace @mkg20001 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.14, NixOS, 20.09beta1083.51aaa3fa1b6 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09beta1083.51aaa3fa1b6, nixos-unstable-21.03pre246062.420f89ceb26"`
 - channels(wucke13): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
cinnamon
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101128
