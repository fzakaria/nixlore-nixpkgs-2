From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wofi-1.2.1 crashes under sway-1.5.1
Date: Sat, 14 Nov 2020 16:48:20 +0000
Message-ID: <103820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103820
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
wofi immediately crashes upon invocation when sway is running as the window manager

**To Reproduce**
Steps to reproduce the behavior:
1. Start sway (`$ sway`)
2. Run wofi (e.g. `$ wofi --show run`). wofi exits with this message: `Gdk-Message: 11:36:41.128: Error 71 (Protocol error) dispatching to Wayland display.`

**Expected behavior**
wofi should display a special floating application launcher window.

**Additional context**
According to [a now-closed issue filed against sway](https://github.com/swaywm/sway/issues/5803), this problem has been fixed on the main SCM branch of wofi

I am using the unstable NixOS channel. Some versions:
* wofi: 1.2.1
* sway: 1.5.1
* gdk-pixbuf (as a wofi dependency): 2.40.0

One work-around is to invoke wofi with the `-n` or `--normal-window` flag. This works for me, but was not necessary with other versions and is less than ideal because it displays wofi as a normal window with different behavior than what wofi would otherwise have; for example by default this window is drawn with the same window border and title bar that any non-launcher floating window would have.

**Notify maintainers**
@Elyhaka is listed as the wofi maintainer.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.77, NixOS, 21.03pre251971.a371c107116 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"nixos-21.03pre251971.a371c107116"`
 - channels(lunasspecto): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- wofi
# a list of nixos modules affected by the problem
module: []
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103820
