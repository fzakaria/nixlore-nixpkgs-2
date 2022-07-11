From: "DriNeo" <DriNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kanboard build failed
Date: Mon, 11 Jul 2022 20:52:32 +0000
Message-ID: <181161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181161
X-GitHub-Login: DriNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
Added 'kanboard' to
```
users.users.username = {
     isNormalUser = true;
	 description = "username";
     extraGroups = [ "networkmanager" "wheel" ]; # Enable ‘sudo’ for the user.
     packages = with pkgs; [
             ....
             kanboard
     ];
};
```
Then ran

`sudo nixos-rebuild --upgrade switch`

### Build log
```
error: hash mismatch in fixed-output derivation '/nix/store/ijkis4ii833kvgsy85dlcrd0fhrb9iyh-source.drv':
         specified: sha256-pLxCm+T9jdn0FFqbTFe1tsIPTaVTT+QDeLHDxrbpGBg=
            got:    sha256-WG2lTPpRG9KQpRdb+cS7CqF4ZDV7JZ8XtNqAI6eVzm0=
error: 1 dependencies of derivation '/nix/store/s75swx6yln5n60zn4b7ghv026ayvlyn4-kanboard-1.2.22.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8mi2326d5pm2ykgbw20pnj0l7i6cs27l-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/14qyc2sjzv14zvk50xj545yqavn01arx-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/iz48xgj68qix028lv5q68c62j99b7sl8-nixos-system-drito-pc-22.05.1322.915f5a5b3cc.drv' failed to build
```
### Additional context
My machine:
```
OS: NixOS 22.05 (Quokka) x86_64
Host: LENOVO 20BECTO1WW
Kernel: 5.15.49
Uptime: 5 hours, 16 mins
Packages: 642 (nix-system), 1163 (nix-user)
Shell: bash 5.1.16
Resolution: 1920x1080
DE: none+bspwm
WM: bspwm
Theme: Graphite-dark [GTK2/3]
Icons: Tela [GTK2/3]
Terminal: alacritty
Terminal Font: Monospace
CPU: Intel i5-4210M (4) @ 3.200GHz
GPU: Intel 4th Gen Core Processor
Memory: 2095MiB / 7629MiB
```
### Notify maintainers

@fpletz
@lheckemann

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.49, NixOS, 22.05 (Quokka), 22.05.1543.71d7a4c037d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181161
