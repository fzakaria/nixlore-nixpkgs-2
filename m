From: "k-u-bux" <k-u-bux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flatpak update throws GLib-GIO:ERROR on NixOS 22.05
Date: Thu, 16 Jun 2022 07:13:16 +0000
Message-ID: <177847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177847
X-GitHub-Login: k-u-bux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After upgrading to 22.05, some subcommands of flatpak abort throwing the error

GLib-GIO:ERROR:../gio/gsocketclient.c:1982:g_socket_client_enumerator_callback: assertion failed: (data->error_info->best_error)
Bail out! GLib-GIO:ERROR:../gio/gsocketclient.c:1982:g_socket_client_enumerator_callback: assertion failed: (data->error_info->best_error)
Aborted (core dumped)

This affects notably 'flatpak update'.


### Steps To Reproduce
1. issue the command "flatpak update" on the command line

### Expected behavior
'flatpak update' completes without error and updates whichever packages can be updated.


### Notify maintainers
There seems to be an empty list of maintainers in 
pkgs/development/libraries/flatpak/default.nix

### Metadata
Output of `nix-shell -p nix-info --run "nix-info -m"` follows:

 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.14, NixOS, 22.05 (Quokka), 22.05.915.9ff91ce2e4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(bux): `"home-manager, nixos-22.05, nixos-20.03-20.03, nixos-20.09-20.09, nixos-21.05-21.05, nixos-21.11-21.11, nixos-22.05-22.05, nixos-unstable, nixpkgs-unstable"`
 - channels(root): `"nixos-22.05, nixos-21.11-21.11, nixos-22.05-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Best regards,

Kai-Uwe Bux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177847
