From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox (and maybe other GTK applications) file dialog does not correctly conform to DPI scaling
Date: Thu, 04 Mar 2021 21:44:02 +0000
Message-ID: <115144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115144
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Firefox (and maybe other applications) file dialog does not correctly conform to DPI scaling.

**To Reproduce**
Steps to reproduce the behavior:
1. Set DPI to `144` via either Xresources or `services.xserver.dpi`.
2. Open Firefox, observe all UI components render at an adequate size and scale.
3. Attempt to use the file picker

**Expected behavior**
Notice the dialog is zoomed in to the point of not being able to use it, and not a small window as it is with no DPI scaling override.

**Screenshots**
![2021-03-04-163912_2256x1504_scrot](https://user-images.githubusercontent.com/78392041/110034256-3954c800-7d08-11eb-8efb-affce6255f59.png)

**Additional context**
I've tried playing with the `GDK_SCALE` and `GDK_DPI_SCALE` environment variables, as well as setting `Xft/DPI` to `(current DPI) * 1024` via Xsettings as per the Debian wiki.

I have not had this issue on any other distributions, specifically Arch.

**Notify maintainers**
@lovesegfault 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.2, NixOS, 21.05.20210228.0aeba64 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115144
