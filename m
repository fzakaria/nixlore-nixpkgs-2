From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME 44 problems with Qt-applications
Date: Fri, 05 May 2023 11:26:07 +0000
Message-ID: <230097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230097
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since the Gnome 44 (under wayland) update, on multiple devices reproducible errors with Qt based applications.

### Steps To Reproduce
- nextcloud-client: The application does not show itself after first start, it is only visible in Activities as an empty frame. You have to restart the application and it works.
- keepassxc: The Drag-and-Drop functionality does not work.

This are only two errors that I found, but I think many Qt-applications are affected. The solution is to set `QT_QPA_PLATFORM=wayland` inside a shell and start the application. The errors vanish. Currently, my workaround is setting it global with
```
  environment.variables = {
    QT_QPA_PLATFORM = "wayland";
  };
```
Perhaps, can you add the variable as a default setting for each gnome under wayland session?
Thank you

### Notify maintainers
@bobby285271
@hedning
@jtojnar
@dasj19
@maxeaubrey

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/pgf87rgkzdbqhhsddpligy8xiwar63w8-stdenv-linux
copying path '/nix/store/pgf87rgkzdbqhhsddpligy8xiwar63w8-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.0, NixOS, 23.05 (Stoat), 23.05pre480050.1a411f23ba2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(goetz): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230097
