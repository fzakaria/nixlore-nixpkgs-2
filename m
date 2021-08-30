From: "kero0" <kero0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error building system when adding services.xserver.enable=true
Date: Mon, 30 Aug 2021 19:40:46 +0000
Message-ID: <136224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136224
X-GitHub-Login: kero0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
System works perfectly fine unless I add `services.xserver.enable = true`. This is currently limiting me to only using wayland and launching from tty instead of using a display manager.

### Steps To Reproduce
1. Add `services.xserver.enable = true` to config
2. run `sudo nixos-rebuild test` from terminal

### Additional context
[Pastebin of result](https://pastebin.com/sfuirQBu). Seems to imply that the issue has something to do with fonts.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.12, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(root): `"nixos-21.11pre312125.21c937f8cb1, home-manager, nixos-hardware"`
 - channels(MyName): `"home-manager, nixos-21.11pre307912.fe01052444c, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136224
