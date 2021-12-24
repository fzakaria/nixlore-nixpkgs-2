From: "muni-corn" <muni-corn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: User dbus service symlinked to nonexistent file
Date: Fri, 24 Dec 2021 16:52:22 +0000
Message-ID: <151974.c1000896929@nixpkgs.nixlore.dev>
In-Reply-To: <151974@nixpkgs.nixlore.dev>
References: <151974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151974#issuecomment-1000896929
X-GitHub-Login: muni-corn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found out that `~/.config/systemd/user/dbus.service` is a dangling symlink on my laptop:

```console
~ 
❯ ll ~/.config/systemd/user/
lrwxrwxrwx  86 harrison 15 Jul 00:33 dbus.service -> /nix/store/kwc8h9pbspkbm18xdd87042n20k4qiv6-dbus-1.12.20/etc/systemd/user/dbus.service
drwxr-xr-x   - harrison 24 Dec 10:33 default.target.wants
lrwxrwxrwx  97 harrison 24 Dec 10:33 dunst.service -> /nix/store/6qh5va54js9clviqfy9vbgm6h6kms6i0-home-manager-files/.config/systemd/user/dunst.service
lrwxrwxrwx 101 harrison 24 Dec 10:33 gammastep.service -> /nix/store/6qh5va54js9clviqfy9vbgm6h6kms6i0-home-manager-files/.config/systemd/user/gammastep.service
drwxr-xr-x   - harrison 24 Dec 10:33 graphical-session.target.wants
lrwxrwxrwx 101 harrison 24 Dec 10:33 hydroxide.service -> /nix/store/6qh5va54js9clviqfy9vbgm6h6kms6i0-home-manager-files/.config/systemd/user/hydroxide.service
lrwxrwxrwx 110 harrison 24 Dec 10:33 muse-status-daemon.service -> /nix/store/6qh5va54js9clviqfy9vbgm6h6kms6i0-home-manager-files/.config/systemd/user/muse-status-daemon.service
lrwxrwxrwx 100 harrison 24 Dec 10:33 spotifyd.service -> /nix/store/6qh5va54js9clviqfy9vbgm6h6kms6i0-home-manager-files/.config/systemd/user/spotifyd.service
lrwxrwxrwx 103 harrison 24 Dec 10:33 sway-session.target -> /nix/store/6qh5va54js9clviqfy9vbgm6h6kms6i0-home-manager-files/.config/systemd/user/sway-session.target
lrwxrwxrwx 101 harrison 24 Dec 10:33 syncthing.service -> /nix/store/6qh5va54js9clviqfy9vbgm6h6kms6i0-home-manager-files/.config/systemd/user/syncthing.service

~ 
❯ stat /nix/store/kwc8h9pbspkbm18xdd87042n20k4qiv6-dbus-1.12.20/etc/systemd/user/dbus.service
stat: cannot statx '/nix/store/kwc8h9pbspkbm18xdd87042n20k4qiv6-dbus-1.12.20/etc/systemd/user/dbus.service': No such file or directory
```
