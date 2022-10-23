From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kinfocenter: wrongly launch systemsettings
Date: Sun, 23 Oct 2022 16:11:42 +0000
Message-ID: <197391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197391
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Exec kinfocenter but systemsettings pops up after upgrading to KDE Plasma 5.26.1.

related: #108356

currently `kinfocenter` is a symlink to `systemsettings5`
which is a shell exec `.systemsettings5-wrapped`
which is a symlink to `systemsettings`
which is a shell exec `.systemsettings-wrapped`
which is the real binary.

And when we exec `kinfocenter`, the binary will finally get `arg[0] == .systemsettings5-wrapped`.

I guess this is the reason. Maybe we should link `kinfocenter` to `systemsettings`?

Or maybe we don't need to wrap the binary if it is a symlink like the `systemsettings5` above? Will this cause other problems?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Upgrage kde plasma to 5.26.1.
2. Exec `kinfocenter`

### Expected behavior
Kinfocenter pop up when exec `kinfocenter`

### Additional context
Add any other context about the problem here.

### Notify maintainers

@ttuegel
@nyanloutre

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 6.0.3-xanmod1, NixOS, 22.11 (Raccoon), 22.11.20221021.301aada`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.11.0`
- nixpkgs: `/nix/store/z59rm6q29zvd8sb1hs305bjpy9wb5bzk-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197391
