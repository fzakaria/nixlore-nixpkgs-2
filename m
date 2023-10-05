From: "MichaelBrunn3r" <MichaelBrunn3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VSCode is set as default for 'inode/directory'. This cannot be configured otherwise
Date: Thu, 05 Oct 2023 18:47:41 +0000
Message-ID: <259239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259239
X-GitHub-Login: MichaelBrunn3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
VSCode is set as the default application for the mime type `inode/directory`. This can't be changed.

### Steps To Reproduce
Steps to reproduce the behavior:
- Add `vscode`, `vscode-fhs`or `vscode.fsh`to `config.environment.systemPackages` or user packages
- Execute `xdg-mime query default inode/directory`-> `code.desktop`
- Set another application as default: `xdg-mime default nautilus.desktop inode/directory`
- Alternatively add this to your config:
```nix
xdg.mime = {
  enable = true;
  defaultApplications = {
    "inode/directory" = ["nautilus.desktop"];
  };
};
```
- Alternatively add this to your config if you are using home-manager:
```nix
home-manager.users.<user>.xdg = {
  enable = true;
  mimeApps = {
    enable = true;
    defaultApplications = {
      "inode/directory" = ["nautilus.desktop"];
    };
  };
};
```
- Execute `xdg-mime query default inode/directory`-> Still `code.desktop`

### Expected behavior
`xdg-mime default nautilus.desktop inode/directory` and the two alternate configurations should change the default application.

### Additional context
I used the command `XDG_UTILS_DEBUG_LEVEL=2 xdg-mime query default inode/directory` to find out more about this issue. All files that home-manager or `config.xdg.mime` configure contain the expected entries:
`~/.config/mimeapps.list`
```
[Default Applications]
inode/directory=nautilus.desktop
```
`/etc/xdg/mimeapps.list`
```
[Default Applications]
inode/directory=nautilus.desktop
```
Here is the full output of running `XDG_UTILS_DEBUG_LEVEL=2 xdg-mime query default inode/directory`:
```zsh
Checking /home/michael/.config/mimeapps.list
Checking /etc/xdg/mimeapps.list
Checking /home/michael/.local/share/applications/mimeapps.list
Checking /home/michael/.local/share/applications/gnome-defaults.list and /home/michael/.local/share/applications/gnome-mimeinfo.cache
Checking /home/michael/.local/share/applications/defaults.list and /home/michael/.local/share/applications/mimeinfo.cache
Checking /nix/store/icgrfdnwnch379gzl25f5rdwjf4m2cmx-gnome-console-44.0/share/applications/gnome-defaults.list and /nix/store/icgrfdnwnch379gzl25f5rdwjf4m2cmx-gnome-console-44.0/share/applications/gnome-mimeinfo.cache
Checking /nix/store/icgrfdnwnch379gzl25f5rdwjf4m2cmx-gnome-console-44.0/share/applications/defaults.list and /nix/store/icgrfdnwnch379gzl25f5rdwjf4m2cmx-gnome-console-44.0/share/applications/mimeinfo.cache
Checking /nix/store/9r06isigxqfa6b41g2cmci0x5fqxi49p-gsettings-desktop-schemas-44.0/share/gsettings-schemas/gsettings-desktop-schemas-44.0/applications/gnome-defaults.list and /nix/store/9r06isigxqfa6b41g2cmci0x5fqxi49p-gsettings-desktop-schemas-44.0/share/gsettings-schemas/gsettings-desktop-schemas-44.0/applications/gnome-mimeinfo.cache
Checking /nix/store/9r06isigxqfa6b41g2cmci0x5fqxi49p-gsettings-desktop-schemas-44.0/share/gsettings-schemas/gsettings-desktop-schemas-44.0/applications/defaults.list and /nix/store/9r06isigxqfa6b41g2cmci0x5fqxi49p-gsettings-desktop-schemas-44.0/share/gsettings-schemas/gsettings-desktop-schemas-44.0/applications/mimeinfo.cache
Checking /nix/store/s2xm96q0wfvd89ph3fgkvx8v5qd17cb1-gtk4-4.10.3/share/gsettings-schemas/gtk4-4.10.3/applications/gnome-defaults.list and /nix/store/s2xm96q0wfvd89ph3fgkvx8v5qd17cb1-gtk4-4.10.3/share/gsettings-schemas/gtk4-4.10.3/applications/gnome-mimeinfo.cache
Checking /nix/store/s2xm96q0wfvd89ph3fgkvx8v5qd17cb1-gtk4-4.10.3/share/gsettings-schemas/gtk4-4.10.3/applications/defaults.list and /nix/store/s2xm96q0wfvd89ph3fgkvx8v5qd17cb1-gtk4-4.10.3/share/gsettings-schemas/gtk4-4.10.3/applications/mimeinfo.cache
Checking /nix/store/icgrfdnwnch379gzl25f5rdwjf4m2cmx-gnome-console-44.0/share/gsettings-schemas/gnome-console-44.0/applications/gnome-defaults.list and /nix/store/icgrfdnwnch379gzl25f5rdwjf4m2cmx-gnome-console-44.0/share/gsettings-schemas/gnome-console-44.0/applications/gnome-mimeinfo.cache
Checking /nix/store/icgrfdnwnch379gzl25f5rdwjf4m2cmx-gnome-console-44.0/share/gsettings-schemas/gnome-console-44.0/applications/defaults.list and /nix/store/icgrfdnwnch379gzl25f5rdwjf4m2cmx-gnome-console-44.0/share/gsettings-schemas/gnome-console-44.0/applications/mimeinfo.cache
Checking /nix/store/8k5vrqfpqs2zvfq5sgcd9k6aw510qwhq-desktops/share/applications/gnome-defaults.list and /nix/store/8k5vrqfpqs2zvfq5sgcd9k6aw510qwhq-desktops/share/applications/gnome-mimeinfo.cache
Checking /nix/store/8k5vrqfpqs2zvfq5sgcd9k6aw510qwhq-desktops/share/applications/defaults.list and /nix/store/8k5vrqfpqs2zvfq5sgcd9k6aw510qwhq-desktops/share/applications/mimeinfo.cache
Checking /home/michael/.local/share/flatpak/exports/share/applications/gnome-defaults.list and /home/michael/.local/share/flatpak/exports/share/applications/gnome-mimeinfo.cache
Checking /home/michael/.local/share/flatpak/exports/share/applications/defaults.list and /home/michael/.local/share/flatpak/exports/share/applications/mimeinfo.cache
Checking /var/lib/flatpak/exports/share/applications/gnome-defaults.list and /var/lib/flatpak/exports/share/applications/gnome-mimeinfo.cache
Checking /var/lib/flatpak/exports/share/applications/defaults.list and /var/lib/flatpak/exports/share/applications/mimeinfo.cache
Checking /home/michael/.nix-profile/share/applications/gnome-defaults.list and /home/michael/.nix-profile/share/applications/gnome-mimeinfo.cache
Checking /home/michael/.nix-profile/share/applications/defaults.list and /home/michael/.nix-profile/share/applications/mimeinfo.cache
Checking /etc/profiles/per-user/michael/share/applications/gnome-defaults.list and /etc/profiles/per-user/michael/share/applications/gnome-mimeinfo.cache
Checking /etc/profiles/per-user/michael/share/applications/defaults.list and /etc/profiles/per-user/michael/share/applications/mimeinfo.cache
code.desktop
```
Of the listed files only `~/.config/mimeapps.list`, `/etc/xdg/mimeapps.list` and  `/etc/profiles/per-user/michael/share/applications/mimeinfo.cache` exist.

`/etc/profiles/per-user/michael/share/applications/mimeinfo.cache`
```
[MIME Cache]
inode/directory=code.desktop;
```
This seems to be the culprit. But it is a read-only file, idk how to configure it with Nix.
I also tried everything again with `org.gnome.nautilus.desktop` and `nautilus` as the default app, same result.

### Notify maintainers

@eadwu  @Synthetica9

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/vfdg65hiv4bwls48588msw8la7452w2q-stdenv-linux
copying path '/nix/store/vfdg65hiv4bwls48588msw8la7452w2q-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.52, NixOS, 23.05 (Stoat), 23.05.20230912.e5f018c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259239
