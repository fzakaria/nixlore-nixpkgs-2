From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow setting `gnome-keyring` components
Date: Fri, 01 Apr 2022 23:58:06 +0000
Message-ID: <166887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166887
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Currently GNOME Keyring is started with all components by its systemd service (included with the package), with no way for the user to change it.

If a user wants to use a separate SSH agent, they're blocked by `gnome-keyring-daemon` which will set `SSH_AUTH_SOCK` even if if was set before.

An ideal fix would be to have an option like Home Manager: https://nix-community.github.io/home-manager/options.html#opt-services.gnome-keyring.components. That way, users could set the components based on their needs.

I'm not entirely sure, but it should be possible to override the service included in the package, just like in [gdm's case](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/x11/display-managers/gdm.nix#L175).

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.0, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220322_d5d4d98`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166887
