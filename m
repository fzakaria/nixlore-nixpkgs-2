From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setting xdg.portal.gtkUsePortal=true causes a significant delay when starting a GNOME session
Date: Fri, 27 Aug 2021 11:20:48 +0000
Message-ID: <135898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135898
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After setting `xdg.portal.gtkUsePortal = true`, logging into a GNOME session (with GDM) until the desktop is shown takes about 70 seconds on my system, while with `xdg.portal.gtkUsePortal = false` it takes about 20 seconds.

### Steps To Reproduce
1. Try logging in when `xdg.portal.gtkUsePortal = false`.
2. Try logging in when `xdg.portal.gtkUsePortal = true`.

### Expected behavior
I would not expect a 3x slowdown.

### Additional context

### Notify maintainers

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.60-hardened1, NixOS, 21.05.2729.9d6766c0f0b (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(alexey): `""`
 - channels(root): `"nixos-21.05.2729.9d6766c0f0b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135898
