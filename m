From: "dedsm" <dedsm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hardware.logitech.wireless.enableGraphical should also add the user to the uinput
Date: Thu, 15 Sep 2022 09:45:13 +0000
Message-ID: <191303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191303
X-GitHub-Login: dedsm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using wayland, solaar depends on uinput being writable by the user to offer some functionalities (for example, the thumb wheel on an MX Master 3 does not work without it).

By enabling uinput and adding the user to the uinput group, this is solved.

### Steps To Reproduce
Steps to reproduce the behavior:
1. set hardware.logitech.wireless.enableGraphical to true
2. make sure hardware.uinput.enable is false
3. side wheel on MX Master 3 doesn't work

### Expected behavior
Side wheel should work, also refer to https://pwr-solaar.github.io/Solaar/rules.html for a better explanation as to what to expect when running on wayland

### Additional context
```
hardware.uinput.enable = true;
users.users.<user>.extraGroups = [ "uinput" ];
```
Makes the problem go away, it would be nice to have this as an option or automatically applied somehow by enabling solaar.

### Notify maintainers

@spinus @ysndr @oxalica @peterhoeg

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.3, NixOS, 22.05 (Quokka), 22.05.3050.d86a4619b7e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05, nixos-unstable"`
 - channels(david): `"home-manager-22.05.tar.gz, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191303
