From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neofetch returns the wrong icon theme
Date: Sun, 10 Jan 2021 01:10:42 +0000
Message-ID: <108903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108903
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`neofetch` returns the wrong icon theme.

**To Reproduce**
Steps to reproduce the behavior:
1. install non default icon theme as example install `pkgs.papirus-icon-theme`
2. set icon theme `gsettings set org.gnome.desktop.interface icon-theme 'Papirus'`
3. run `neofetch`
4. `neofetch` shows `Icons: Adwaita [GTK2/3]`

**Expected behavior**
Icon theme should show `Icons: Papirus [GTK2/3]`

**Additional context**
When I call gsettings in a terminal I get:
```bash
> gsettings get org.gnome.desktop.interface icon-theme
'Papirus'
```
When I append the [source](https://github.com/dylanaraps/neofetch/blob/master/neofetch) from Nixos with:
```bash
set -x
get_icons
```
And I run it, I get on line [3067-3068](https://github.com/dylanaraps/neofetch/blob/master/neofetch#L3067-L3068):
```bash
++ gsettings get org.gnome.desktop.interface icon-theme
+ gtk3_theme=''\''Adwaita'\'''
+ gtk2_theme=''\''Adwaita'\'''
```
I suspect some variable is missing so that the icon theme can be correctly detected.

---

I've also asked in the Nixos discord group, but I couldn't figure out how to fix it: <https://discordapp.com/channels/568306982717751326/570351749848891393/797617960650014720>

**Notify maintainers**
@alistairbill @konimex

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.86, NixOS, 21.03pre262020.f211631c1cb (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.03pre262020.f211631c1cb, home-manager-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of Nixos modules affected by the problem
module:
- neofetch
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108903
