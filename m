From: "tad-lispy" <tad-lispy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?No_such_schema_=E2=80=9Corg.gnome.mutter=E2=80=9D?=
Date: Fri, 26 Feb 2021 22:15:35 +0000
Message-ID: <114514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114514
X-GitHub-Login: tad-lispy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Following [the Arch Wiki on HiDPI](https://wiki.archlinux.org/index.php/HiDPI#Wayland) I'm trying to enable fractional scaling in Gnome 3.36.5 (installed via nixos-20.09 channel).

**To Reproduce**
Steps to reproduce the behavior:
1. Install Gnome DE with Wayland

   ```nix
   {
     services.xserver.enable = true;
     services.xserver.desktopManager.gnome3.enable = true;
     services.xserver.displayManager.gdm.wayland = true;
     services.xserver.displayManager.gdm.enable = true;
   }
   ```
2. Try enabling the fractional scaling

   ```
   $ gsettings set org.gnome.mutter experimental-features '["scale-monitor-framebuffer"]'
   No such schema “org.gnome.mutter”
   ```

**Expected behavior**

Fractional scaling option visible in Gnome Settings

**Screenshots**

Firefox window correctly scaled on primary display (200%)
![image](https://user-images.githubusercontent.com/1684495/109359997-b86c7b00-7886-11eb-925a-4b656f8b181b.png)

Same window on secondary display (should be 100%, but all elements are too big)
![image](https://user-images.githubusercontent.com/1684495/109360065-d9cd6700-7886-11eb-9798-0906a13af3fa.png)

The fractional scaling toggle should be visible here:
![image](https://user-images.githubusercontent.com/1684495/109359888-8529ec00-7886-11eb-9ed8-cb3871f2e5e5.png)

**Additional context**

The same issue is reported in the Mutter repo on GNOME GitLab: https://gitlab.gnome.org/GNOME/mutter/-/issues/1569

Reporter claims that the scaling was correct in GNOME version 3.36, but I can't confirm it.

**Notify maintainers**

@hedning
@jtojnar
@worldofpeace
@dasj19


**Metadata**

```
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.18, NixOS, 20.09.3301.42809feaa9f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3301.42809feaa9f"`
 - channels(tad): `"home-manager-20.09"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/114514
