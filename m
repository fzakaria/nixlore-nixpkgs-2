From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-session not fully systemd managed
Date: Sat, 29 Apr 2023 16:23:14 +0000
Message-ID: <228946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228946
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we are not using the `--builtin` session for GNOME Shell but it looks like at least the GDM greeter is still relying on that, as evidenced by the logs:
```
gnome-session-binary[962]: GnomeDesktop-DEBUG(+): Not systemd managed, will not move PID 1193 into transient scope
```
Debug config
```nix
services.xserver = {
  enable = true;

  displayManager.gdm = {
    enable = true;
    debug = true;
  };
  desktopManager.gnome = {
    enable = true;
    debug = true;
  };
};
```
cc @NixOS/gnome

Related:
- non-systemd support [might be removed](https://gitlab.gnome.org/GNOME/gnome-session/-/merge_requests/93) from gnome-sesion – although `--builtin` currently remains
- Pantheon’s Gala is still using `--builtin`: https://github.com/NixOS/nixpkgs/pull/140429
- ~~So is [flashback](https://github.com/NixOS/nixpkgs/blob/e7f0c8e63b47151a04649646cb24fa6d4a21b280/pkgs/desktops/gnome/misc/gnome-flashback/default.nix#L187) cc @chpatrick~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228946
