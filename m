From: "jacob-swanson" <jacob-swanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: klipper-firmware not working due to missing board-link directory
Date: Tue, 04 Jul 2023 05:07:06 +0000
Message-ID: <241413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241413
X-GitHub-Login: jacob-swanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am attempting to flash my SKR Mini E3 V3 from my raspberry pi using the `klipper-flash-mcu` command, but it's not working correctly. It seems that some files are missing from the nix store.

### Steps To Reproduce
Steps to reproduce the behavior:
I've setup Klipper with the following config:
```nix
services.klipper = {
    enable = true;
    firmwares = {
      mcu = {
        enable = true;
        configFile = ./firmware.cfg;
        serial = "/dev/ttyACM0";
      };
    };
    configFile = ./klipper.cfg;
  };
```

Then on my pi, when I run `klipper-flash-mcu`:
```console
[root@voron-v0:~]# klipper-flash-mcu 
make: Entering directory '/nix/store/xc0cg69yq7r6kj2azwpnnqkqg0g3i0i9-source'
sh: line 1: /nix/store/vlw3mh75hqam27l78rdg3p46m4fmvjdj-klipper-firmware-mcu-unstable-2023-04-24/board-link: Read-only file system
Makefile:103: /nix/store/vlw3mh75hqam27l78rdg3p46m4fmvjdj-klipper-firmware-mcu-unstable-2023-04-24/board-link: No such file or directory
make: *** [Makefile:101: /nix/store/vlw3mh75hqam27l78rdg3p46m4fmvjdj-klipper-firmware-mcu-unstable-2023-04-24/board-link] Error 1
make: Leaving directory '/nix/store/xc0cg69yq7r6kj2azwpnnqkqg0g3i0i9-source'
```

### Expected behavior
`klipper-flash-mcu` flashes the mcu.

### Additional context

I'm using [colmena](https://github.com/zhaofengli/colmena) to apply the changes, and I have `deployment.buildOnTarget = true` set since the other machine is x86.

Contents of the kipper firmware directory
```console
[root@voron-v0:~]# ls /nix/store/vlw3mh75hqam27l78rdg3p46m4fmvjdj-klipper-firmware-mcu-unstable-2023-04-24
config  klipper.bin  klipper.elf
```


### Notify maintainers

@vtuan10 

### Metadata

```console
[root@voron-v0:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.36, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241413
