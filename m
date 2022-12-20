From: "x3rAx" <x3rAx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `httpie-3.2.1` on unstable fails to install (tests are failing)
Date: Tue, 20 Dec 2022 08:31:04 +0000
Message-ID: <206976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206976
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add unstable channel:
   ```
   $ nix-channel --add https://nixos.org/channels/nixos-unstable nixos-unstable
   $ nix-channel --update nixos-unstable
   ```
2. Set the unstable channel as temporary default:
   ```
   $ export NIX_PATH="nixpkgs=/nix/var/nix/profiles/per-user/$USER/channels/nixos-unstable:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/$USER/channels"
   ```
2. Install `httpie` either way:
   - `nix-shell -p httpie`
   - `nix-env -iA nixos-unstable.httpie`
   - through `configuration.nix` and `nixos-rebuild build`
   - through `home-manager`

### Build log
https://gist.github.com/x3rAx/682292d32420967d5c3381119c9d7894#file-nix-httpie-bild-log-txt-L410

### Additional context
One of my systems runs on unstable channel. It happens to me since 2022-12-18 when I ran `nixos-rebuild switch --upgrade`.

### Notify maintainers

@antono @relrod @schneefux @SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.83, NixOS, 23.05 (Stoat), 23.05pre435935.04f574a1c0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos-22.11"`
 - channels(x3ro): `"home-manager, n, n-22-11-22.11, nixos-unstable, nu"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206976
