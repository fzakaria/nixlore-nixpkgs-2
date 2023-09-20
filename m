From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Certain packages do not respect the `NIXOS_OZONE_WL` environment variable
Date: Wed, 20 Sep 2023 22:14:37 +0000
Message-ID: <256401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256401
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A few electron applications do not use `NIXOS_OZONE_WL` environment variable to change settings.
This causes a black screen when using these packages on wayland.

Packages I have found not to work:

- postman
- beekeeper-studio

This was made known to me by @redyf on Discord.

### Steps To Reproduce
Steps to reproduce the behavior:
`nix-shell -p beekeeper-studio`
`beekeeper-studio`
Black screen.

### Expected behavior
![image](https://github.com/NixOS/nixpkgs/assets/67164465/1bef5f3a-72ea-4ecf-aa2e-5d4631fb3cfa)

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/67164465/12859d43-8cd5-4b02-9f97-7fa0637ad09d)

### Additional context
A temporary work around is to run the application with the `--use-gl=desktop` flag.

### Notify maintainers

I will work on this myself.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.52, NixOS, 23.11 (Tapir), 23.11.20230914.f2ea252`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.17.0`
 - channels(iogamaster): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256401
