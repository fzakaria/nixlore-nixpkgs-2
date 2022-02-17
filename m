From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fcitx5: `fcitx5-with-addons` should wrap other commands
Date: Thu, 17 Feb 2022 08:23:52 +0000
Message-ID: <160437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160437
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:
---

I realized that my understanding of the "bug" initially described on this issue was wrong.

The issue I have is that `fcitx5-with-addons` only wraps around `fcitx5`, so other commands would be oblivious to addons on the system. See https://github.com/NixOS/nixpkgs/issues/160437#issuecomment-1042755001

An example of when this can be problematic:
1. Configure Fcitx to use an IME provided by an addon, like Mozc
2. Start Fcitx with `fcitx5-remote` or `fcitx5-configtool`
3. Mozc won't be recognized as a valid input method, and will be deleted from your config

Also, you just won't be able to use Mozc in this scenario until you kill the Fcitx process and start it again "properly".

Old stuff:
---

### Describe the bug
`fcitx5`'s Addon Config Dir seems to default to `/nix/store/<fcitx5>/share/fcitx/addon` instead of `/nix/store/<fcitx5-with-addons>/share/fcitx5/addon/`.

### Steps To Reproduce
Steps to reproduce the behavior:

Install `fcitx5` by setting `i18n.inputMethod.enabled = "fcitx5"`

This can be confirmed by the outputs of `fcitx5-diagnose`:
```
$ fcitx-diagnose
<omitted>
# Configuration:
## Fcitx Addons:
1.  Addon Config Dir:

    Found fcitx5 addon config directory: `/nix/store/gzvzx5cz4s15g4dkg8vyn960v8smmkc4-fcitx5-5.0.14/share/fcitx5/addon`.
<omitted>
```
### Expected behavior
It should instead default to `/nix/store/<fcitx5-with-addons>/share/fcitx5/addon/`, as it would break optional plugins like `fcitx5-mozc`.

### Additional context
Content of `fcitx5`:
```sh-session
$ ls -lA /nix/store/gzvzx5cz4s15g4dkg8vyn960v8smmkc4-fcitx5-5.0.14/share/fcitx5/addon
total 72
-r--r--r-- 2 root root 586 Jan  1  1970 classicui.conf
-r--r--r-- 2 root root 399 Jan  1  1970 clipboard.conf
-r--r--r-- 2 root root 271 Jan  1  1970 dbus.conf
-r--r--r-- 2 root root 356 Jan  1  1970 dbusfrontend.conf
-r--r--r-- 2 root root 320 Jan  1  1970 fcitx4frontend.conf
-r--r--r-- 2 root root 350 Jan  1  1970 ibusfrontend.conf
-r--r--r-- 2 root root 666 Jan  1  1970 imselector.conf
-r--r--r-- 2 root root 358 Jan  1  1970 keyboard.conf
-r--r--r-- 2 root root 480 Jan  1  1970 kimpanel.conf
-r--r--r-- 2 root root 779 Jan  1  1970 notificationitem.conf
-r--r--r-- 2 root root 646 Jan  1  1970 notifications.conf
-r--r--r-- 2 root root 369 Jan  1  1970 quickphrase.conf
-r--r--r-- 2 root root 278 Jan  1  1970 spell.conf
-r--r--r-- 2 root root 817 Jan  1  1970 unicode.conf
-r--r--r-- 2 root root 275 Jan  1  1970 wayland.conf
-r--r--r-- 2 root root 464 Jan  1  1970 waylandim.conf
-r--r--r-- 2 root root 210 Jan  1  1970 xcb.conf
-r--r--r-- 2 root root 595 Jan  1  1970 xim.conf
```
Contents of `fcitx5-with-addons` with `fcitx5-mozc` installed:
```sh-session
$ ls -lA /nix/store/24p7w05im9zfa29c4vl4rsmm38xb3pxs-fcitx5-with-addons-5.0.14/share/fcitx5/addon/
total 0
lrwxrwxrwx 2 root root 91 Jan  1  1970 classicui.conf -> /nix/store/gzvzx5cz4s15g4dkg8vyn960v8smmkc4-fcitx5-5.0.14/share/fcitx5/addon/classicui.conf
lrwxrwxrwx 2 root root 91 Jan  1  1970 clipboard.conf -> /nix/store/gzvzx5cz4s15g4dkg8vyn960v8smmkc4-fcitx5-5.0.14/share/fcitx5/addon/clipboard.conf
lrwxrwxrwx 2 root root 86 Jan  1  1970 dbus.conf -> /nix/store/gzvzx5cz4s15g4dkg8vyn960v8smmkc4-fcitx5-5.0.14/share/fcitx5/addon/dbus.conf
lrwxrwxrwx 2 root root 94 Jan  1  1970 dbusfrontend.conf -> /nix/store/gzvzx5cz4s15g4dkg8vyn960v8smmkc4-fcitx5-5.0.14/share/fcitx5/addon/dbusfrontend.conf
lrwxrwxrwx 2 root root 96 Jan  1  1970 fcitx4frontend.conf -> /nix/store/gzvzx5cz4s15g4dkg8vyn960v8smmkc4-fcitx5-5.0.14/share/fcitx5/addon/fcitx4frontend.conf
lrwxrwxrwx 2 root root 94 Jan  1  1970 ibusfrontend.conf -> /nix/store/gzvzx5cz4s15g4dkg8vyn960v8smmkc4-fcitx5-5.0.14/share/fcitx5/addon/ibusfrontend.conf
lrwxrwxrwx 2 root root 91 Jan  1  1970 imeapi.conf -> /nix/store/hzkw9j6h3zdgbnq0nxc1xwc85q7b8nkm-fcitx5-lua-5.0.6/share/fcitx5/addon/imeapi.conf
lrwxrwxrwx 2 root root 92 Jan  1  1970 imselector.conf -> /nix/store/gzvzx5cz4s15g4dkg8vyn960v8smmkc4-fcitx5-5.0.14/share/fcitx5/addon/imselector.conf
lrwxrwxrwx 2 root root 90 Jan  1  1970 keyboard.conf -> /nix/store/gzvzx5cz4s15g4dkg8vyn960v8smmkc4-fcitx5-5.0.14/share/fcitx5/addon/keyboard.conf
lrwxrwxrwx 2 root root 90 Jan  1  1970 kimpanel.conf -> /nix/store/gzvzx5cz4s15g4dkg8vyn960v8smmkc4-fcitx5-5.0.14/share/fcitx5/addon/kimpanel.conf
lrwxrwxrwx 2 root root 99 Jan  1  1970 luaaddonloader.conf -> /nix/store/hzkw9j6h3zdgbnq0nxc1xwc85q7b8nkm-fcitx5-lua-5.0.6/share/fcitx5/addon/luaaddonloader.conf
lrwxrwxrwx 2 root root 98 Jan  1  1970 mozc.conf -> /nix/store/vwiaxsza9s8xmw1r1vdyjcmdmwyll07q-fcitx5-mozc-2.26.4220.102/share/fcitx5/addon/mozc.conf
lrwxrwxrwx 2 root root 98 Jan  1  1970 notificationitem.conf -> /nix/store/gzvzx5cz4s15g4dkg8vyn960v8smmkc4-fcitx5-5.0.14/share/fcitx5/addon/notificationitem.conf
lrwxrwxrwx 2 root root 95 Jan  1  1970 notifications.conf -> /nix/store/gzvzx5cz4s15g4dkg8vyn960v8smmkc4-fcitx5-5.0.14/share/fcitx5/addon/notifications.conf
lrwxrwxrwx 2 root root 93 Jan  1  1970 quickphrase.conf -> /nix/store/gzvzx5cz4s15g4dkg8vyn960v8smmkc4-fcitx5-5.0.14/share/fcitx5/addon/quickphrase.conf
lrwxrwxrwx 2 root root 87 Jan  1  1970 spell.conf -> /nix/store/gzvzx5cz4s15g4dkg8vyn960v8smmkc4-fcitx5-5.0.14/share/fcitx5/addon/spell.conf
lrwxrwxrwx 2 root root 89 Jan  1  1970 unicode.conf -> /nix/store/gzvzx5cz4s15g4dkg8vyn960v8smmkc4-fcitx5-5.0.14/share/fcitx5/addon/unicode.conf
lrwxrwxrwx 2 root root 89 Jan  1  1970 wayland.conf -> /nix/store/gzvzx5cz4s15g4dkg8vyn960v8smmkc4-fcitx5-5.0.14/share/fcitx5/addon/wayland.conf
lrwxrwxrwx 2 root root 91 Jan  1  1970 waylandim.conf -> /nix/store/gzvzx5cz4s15g4dkg8vyn960v8smmkc4-fcitx5-5.0.14/share/fcitx5/addon/waylandim.conf
lrwxrwxrwx 2 root root 85 Jan  1  1970 xcb.conf -> /nix/store/gzvzx5cz4s15g4dkg8vyn960v8smmkc4-fcitx5-5.0.14/share/fcitx5/addon/xcb.conf
lrwxrwxrwx 2 root root 85 Jan  1  1970 xim.conf -> /nix/store/gzvzx5cz4s15g4dkg8vyn960v8smmkc4-fcitx5-5.0.14/share/fcitx5/addon/xim.conf
```
### Notify maintainers

@poscat0x04, I guess?

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.7, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `"nixos"`
 - channels(plumeus): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160437
