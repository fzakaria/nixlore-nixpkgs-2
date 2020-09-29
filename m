From: "Kazimazi" <Kazimazi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Waybar 0.9.3 looks for it's configuration in the wrong directory
Date: Tue, 29 Sep 2020 02:42:13 +0000
Message-ID: <99057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99057
X-GitHub-Login: Kazimazi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Waybar looks for config in `//nix/store/blabla-waybar-0.9.3/etc/xdg/waybar/config`. Notice the `/` prefix. I would like waybar to source it's config file from `/etc/xdg/waybar/config`. 0.9.1 version is clean from this behavior.

**To Reproduce**
Steps to reproduce the behavior:
1. Have waybar 0.9.3
2. Have your config saved in `/etc/xdg/waybar/config`
3. Start waybar.

**Expected behavior**
It sources config from `/etc/xdg/waybar/config`.

**Additional context**
There was a very useful discussion in Alexays/Waybar#714.

**Notify maintainers**
@FlorianFranzen @minijackson @Synthetica9 

**Metadata**
```
> nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/rlknkw60sngvky1rkrdws0qik3scjcln-bash-interactive-4.4-p23-dev
copying path '/nix/store/rlknkw60sngvky1rkrdws0qik3scjcln-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.11, NixOS, 20.09beta514.a9226f2b3a5 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(kazimazi): `""`
 - channels(root): `"nixos-20.09beta514.a9226f2b3a5, nixos-stable-20.03.3021.5659cb448e9, nixos-unstable-21.03pre244416.daaa0e33505"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: waybar
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99057
