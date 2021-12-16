From: "zeta-00" <zeta-00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Need to resolve the issue of WordPress migration/backup/restore/caching plugins not working with services.wordpress nixos option?
Date: Thu, 16 Dec 2021 10:16:27 +0000
Message-ID: <150951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150951
X-GitHub-Login: zeta-00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I activate a migration/backup/restore/caching plugin, it throws an error saying that the /nix/store/plugin/path cannot change and that file permissions are required. I'm guess this is because these folders and files are set to be immutable by nix to preserve reproducibility and to keep the software from breaking, but some plugins do not work with the way nix sets the filesystem.

Anyways, is there anything on your end that you can do to fix this issue?
Thanks in advance for the help!

### Steps to reproduce

Activate a migration/backup/restore/caching plugin installed with nix using services.wordpress nixos option.

## Technical details

Some plugins are unable to change the folders and files when activated, thus breaking in the process.

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-21.11.334247.573095944e7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150951
