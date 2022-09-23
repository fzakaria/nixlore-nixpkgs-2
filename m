From: "Occhioverde" <Occhioverde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't execute standalone KDE Connect
Date: Fri, 23 Sep 2022 12:32:31 +0000
Message-ID: <192608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192608
X-GitHub-Login: Occhioverde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to execute KDE Connect CLI commands on a standalone setup (i.e. downloaded through `nix shell nixpkgs#libsForQt5.kdeconnect-kde` without having enabled KDE Plasma in NixOS config) leads to app crash with the following error:
```console
error activating kdeconnectd: QDBusError("org.freedesktop.DBus.Error.ServiceUnknown", "The name org.kde.kdeconnect was not provided by any .service files")
error: The name org.kde.kdeconnect was not provided by any .service files
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Setup NixOS to only provide a wl-roots compositor (e.g. Hyprland)
2. Open a Nix Shell with `nix shell nixpkgs#libsForQt5.kdeconnect-kde`
3. Run `kdeconnect-cli --refresh`, `kdeconnect-cli --list-available`, `kdeconnect-cli --pair` or similar
4. See error

### Expected behavior
KDE Connect should start without errors and pair to other devices

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers

@FRidh

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.68, NixOS, 22.11 (Raccoon), 22.11.20220918.f677051`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192608
