From: "andr1an" <andr1an@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config does not resolve absolute path to --root arg
Date: Sun, 20 Feb 2022 08:59:22 +0000
Message-ID: <161032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161032
X-GitHub-Login: andr1an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When you are installing NixOS and running `nixos-generate-config`, if you specify i.e. `--root .` when current directory is `/mnt`, the script does not resolve the absolute path to the specified directory, so it does not generate file systems paths in `/mnt/etc/nixos/hardware-configuration.nix`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start to install NixOS how it's described in the guide
2. On the step with `nixos-generate-config --root /mnt`, proceed to `/mnt` directory and run `nixos-generate-config --root .` instead

### Expected behavior
Script resolves the path of `--root` argument and generates proper `/mnt/etc/nixos/hardware-configuration.nix`

### Screenshots
https://user-images.githubusercontent.com/2047951/154846991-dadd8df4-5800-4828-a13d-eb4513470db8.png

### Additional context
Not applicable

### Notify maintainers

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/6iw7yxcpsn4p7q2lf93n021gjzji8lbl-bash-interactive-5.1-p8-dev
copying path '/nix/store/6iw7yxcpsn4p7q2lf93n021gjzji8lbl-bash-interactive-5.1-p8-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.98, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161032
