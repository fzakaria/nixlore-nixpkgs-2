From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lutris wines can't open browser links with KIO Client
Date: Mon, 05 Jun 2023 01:17:30 +0000
Message-ID: <235995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235995
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Whenever an application running through a Lutris wine version tries to open a link, I get the following window:
![image](https://github.com/NixOS/nixpkgs/assets/41551785/03864c1e-538b-44ba-a5b4-30effbfc82c1)
But when I press continue, the link is not open.

This can also be reproduced by on Lutris doing "Open Bash terminal" and running `wine winebrowser google.com`

### Steps To Reproduce
1. Run lutris. (`NIXPKGS_ALLOW_UNFREE=1 nix-shell -p lutris --run lutris`)
2. Go to wine > Manage versions and install a wine version if none installed already.
3. Go to main menu or select a game that runs with wine and to the right of the play button press the wine icon > open Bash terminal
4. In the new terminal run `wine winebrowser google.com`

### Expected behavior
Should open links in my browser of choice.

### Additional context

The error I get in the logs is this:
```
kf.config.core: Access to ' "/etc/profiles/per-user/yeshey/share/applications/vivaldi-stable.desktop" ' denied, not owned by root and executable flag not set.
kf.kio.core: Unable to open replacement file for "/etc/profiles/per-user/yeshey/share/applications/vivaldi-stable.desktop" "Existing file /etc/profiles/per-user/yeshey/share/applications/vivaldi-stable.desktop is not writable"
```
That file seems to be owned by root tho:
```bash
> ll /etc/profiles/per-user/yeshey/share/applications/vivaldi-stable.desktop
lrwxrwxrwx 2 root root 103 jan  1  1970 /etc/profiles/per-user/yeshey/share/applications/vivaldi-stable.desktop -> /nix/store/04vj57an335hw7wclgd33c93mikk8k58-home-manager-path/share/applications/vivaldi-stable.desktop
```
This might not be specific to lutris, or might be a common problem, I noticed the application `heroic` has this problem too, for example by opening heroic > Stores > Epic Store > Open in browser

([Also reported on the wine reddit](https://www.reddit.com/r/wine_gaming/comments/xuic32/browser_links_not_working/))

### Notify maintainers

@Madouura

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.108, NixOS, 22.11 (Raccoon), 22.11.20230428.7449971`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixpkgs-22.11"`
 - channels(yeshey): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
```console
> nix-shell -p neofetch --run "neofetch"
          ▗▄▄▄       ▗▄▄▄▄    ▄▄▄▖            yeshey@nixOS-Laptop 
          ▜███▙       ▜███▙  ▟███▛            ------------------- 
           ▜███▙       ▜███▙▟███▛             OS: NixOS 22.11.20230428.7449971 (Raccoon) x86_64 
            ▜███▙       ▜██████▛              Host: LENOVO LNVNB161216 
     ▟█████████████████▙ ▜████▛     ▟▙        Kernel: 5.15.108 
    ▟███████████████████▙ ▜███▙    ▟██▙       Uptime: 4 hours, 36 mins 
           ▄▄▄▄▖           ▜███▙  ▟███▛       Packages: 2114 (nix-system), 1930 (nix-user), 29 (flatpak) 
          ▟███▛             ▜██▛ ▟███▛        Shell: bash 5.1.16 
         ▟███▛               ▜▛ ▟███▛         Resolution: 1920x1080 
▟███████████▛                  ▟██████████▙   DE: Plasma 
▜██████████▛                  ▟███████████▛   WM: KWin 
      ▟███▛ ▟▙               ▟███▛            Icons: breeze-dark [GTK2/3] 
     ▟███▛ ▟██▙             ▟███▛             Terminal: .konsole-wrappe 
    ▟███▛  ▜███▙           ▝▀▀▀▀              CPU: Intel i7-9750H (12) @ 4.500GHz 
    ▜██▛    ▜███▙ ▜██████████████████▛        GPU: NVIDIA GeForce RTX 2060 Mobile 
     ▜▛     ▟████▙ ▜████████████████▛         GPU: Intel CoffeeLake-H GT2 [UHD Graphics 630] 
           ▟██████▙       ▜███▙               Memory: 9081MiB / 15878MiB 
          ▟███▛▜███▙       ▜███▙
         ▟███▛  ▜███▙       ▜███▙                                     
         ▝▀▀▀    ▀▀▀▀▘       ▀▀▀▘                                     

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235995
