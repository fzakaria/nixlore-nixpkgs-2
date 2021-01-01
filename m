From: "aswan89" <aswan89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Shiori systemd service fails - `cannot set up thread-local storage: cannot set %fs base address for thread-local storage`
Date: Fri, 01 Jan 2021 17:43:35 +0000
Message-ID: <108146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108146
X-GitHub-Login: aswan89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Systemd unit `shiori.service` fails with error  `cannot set up thread-local storage: cannot set %fs base address for thread-local storage` after `nixos-rebuild switch` when `services.shiori.enable` is set to true.

### Steps to reproduce

1. Edit `configuration.nix` to include `services.shiori.enable = true;`
2. `nixos-rebuild switch`
3. `journalctl -u shiori`

## Technical details

The strange part is that I can add `pkgs.shiori` to `environment.systemPackages` and run `shiori serve` manually without encountering the error which makes me suspect something about the service configuration.

Mentioning @minijackson since they contributed the shiori module.

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.81, NixOS, 21.03pre260232.733e537a8ad (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.03pre260232.733e537a8ad"`
 - channels(andrew): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108146
