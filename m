From: "tgharib" <tgharib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Steam] Dota fails to launch after Jan 31 update
Date: Tue, 01 Feb 2022 00:19:22 +0000
Message-ID: <157614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157614
X-GitHub-Login: tgharib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When launching dota from steam, it errors out with an error about `libpangoft`.

Dota was working yesterday. It broke today (Jan 31) after an update. I believe the update switched the game to use the soldier runtime (which runs the game inside a container). Before, I believe dota was running uncontainerized.

I filed a bug report on the dota tracker: https://github.com/ValveSoftware/Dota-2/issues/2018

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch steam
2. Launch dota

### Expected behavior
The game to launch.

### Screenshots
![screenshot](https://user-images.githubusercontent.com/6457015/151892698-35fa063c-9922-416d-9b90-2732e3d8099c.png)

### Additional context
Steam installed through `programs.steam.enable = true;`.

### Notify maintainers
@jagajaga @jonringer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix > nix-info -m
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «string»:1:9:

            1| (import <nixpkgs> {}).stdenv.hostPlatform.system
             |         ^
 - system: `0`
 - host os: `Linux 5.10.93, NixOS, 21.11 (Porcupine)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - channels(root): `""`
 - channels(owner): `""`
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «string»:1:1:

            1| <nixpkgs>
             | ^
 - nixpkgs: `0`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157614
