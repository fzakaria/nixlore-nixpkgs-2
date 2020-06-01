From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: some xfce panel plugins don't work unless defined in systemPackages
Date: Mon, 01 Jun 2020 12:05:43 +0000
Message-ID: <89302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89302
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
At least 
```
    xfce.xfce4-xkb-plugin
    xfce.xfce4-cpugraph-plugin
    xfce.xfce4-systemload-plugin
    xfce.xfce4-cpufreq-plugin
```
plugins are not available in xfce panel setup unless installed via `environment.systemPackages`. 

Tried `home-manager` packages and `nix-env -iA` options, neither works.

**To Reproduce**
1. `xserver.....xfce.enable = true`
2. `nix-env -iA xfce.xfce4-xkb-plugin` || `home.packages = [ ... pkgs.xfce.xfce4-xkb-plugin ...]`
3. setup plugin in xfce panel (panel -> add new items)

**Expected behavior**
_Keyboard plugin_ should be listed among available plugins.

**Actual behavior**
The plugin is *not* listed.

**Additional context**
Using `home-manager` for `~`.

**Notify maintainers**
@AndersonTorres 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.15, NixOS, 20.09pre227577.135073a87b7 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(user): `"home-manager, nixos-20.09pre227294.46f975f81e0, stable-19.09.2505.35eda4aede5, unstable-20.09pre227294.46f975f81e0"`
 - channels(test): `"home-manager"`
 - channels(root): `"nixos-20.09pre227577.135073a87b7, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: pkgs.xfce
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89302
