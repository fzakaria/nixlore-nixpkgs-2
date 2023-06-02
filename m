From: "scarf005" <scarf005@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE SDDM wrongly shows `nixbld` users after installing nix
Date: Fri, 02 Jun 2023 08:28:00 +0000
Message-ID: <235546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235546
X-GitHub-Login: scarf005
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

1. `nixbld` user UIDs ranges from `30001..30032`.
2. in `/etc/sddm.conf.d/kde_settings.conf`, default `MaximumUid` is set to 60000.
3. this causes SDDM into thinking that there are 32 more users.
4. due to increased number of available 'users', SDDM enables `username` field, which isn't desired.

list of nixbld users
```sh
$ cut -d: -f1,3 /etc/passwd | sort -t: -k2 -n 
# ...
scarf:1000
nixbld1:30001
nixbld2:30002
nixbld3:30003
nixbld4:30004
nixbld5:30005
nixbld6:30006
nixbld7:30007
nixbld8:30008
nixbld9:30009
nixbld10:30010
nixbld11:30011
nixbld12:30012
nixbld13:30013
nixbld14:30014
nixbld15:30015
nixbld16:30016
nixbld17:30017
nixbld18:30018
nixbld19:30019
nixbld20:30020
nixbld21:30021
nixbld22:30022
nixbld23:30023
nixbld24:30024
nixbld25:30025
nixbld26:30026
nixbld27:30027
nixbld28:30028
nixbld29:30029
nixbld30:30030
nixbld31:30031
nixbld32:30032
nobody:65534
```
### Steps To Reproduce
Steps to reproduce the behavior:

1. [install nix package manager](https://nixos.org/download.html#nix-install-linux) in multi-user environment.
2. log out. (or run `sddm-greeter --test-mode --theme /usr/share/sddm/themes/breeze/`)
3. `username` field is enabled.

### Expected behavior

installing nix does not affect SDDM.

### Screenshots

| Before | After |
|--------|--------|
| ![before][before] | ![after][after] |

[before]: https://github.com/NixOS/nixpkgs/assets/54838975/c2747f72-1eca-4138-8419-d65550bff6de
[after]: https://github.com/NixOS/nixpkgs/assets/54838975/36506b01-d591-4e79-b16c-c7505f190bb0

### Additional context

to fix (or workaround), lower `MaximumUid` in `/etc/sddm.conf.d/kde_settings.conf` to 30000. then SDDM will exclude `nixbld` users.

i'm not sure how this behavior should be handled:
- make a warning message `"lower your MaximumUid"`?
- automatically reduce `MaximumUid`?

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.2-060302-generic, Ubuntu, 23.04 (Lunar Lobster), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
```
Operating System: Kubuntu 23.04
KDE Plasma Version: 5.27.4
KDE Frameworks Version: 5.104.0
Qt Version: 5.15.8
Kernel Version: 6.3.2-060302-generic (64-bit)
Graphics Platform: X11
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235546
