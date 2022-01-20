From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build container with init script
Date: Thu, 20 Jan 2022 10:16:13 +0000
Message-ID: <155839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155839
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After updating from b2737d4980a17cc2b7d600d7d0b32fd7333aca88 to d5dae6569ea9952f1ae4e727946d93a71c507821, my config no longer builds:
```
error: Cannot merge definitions of `system.build.installBootLoader'. Definition values:
       - In `/nix/store/1q3bx2vjp4afq1wglhxgva9rhs69k8ri-source/nixos/modules/virtualisation/container-config.nix': "/nix/store/176gh50y24c0lx2bnnmsvf9wazb73php-coreutils-9.0/bin/true"
       - In `/nix/store/1q3bx2vjp4afq1wglhxgva9rhs69k8ri-source/nixos/modules/system/boot/loader/init-script/init-script.nix': <derivation /nix/store/65w7c71fli7vh0gnqa11272jrc6bqjxj-init-script-builder.sh.drv>
```
Those two modules appear to by enabled by the [copy](https://github.com/jtojnar/nixfiles/blob/1389878159d1957469b4e596894410d83ac35b53/hosts/azazel/vpsadminos.nix#L27-L29) of the [vpsadminos module](https://github.com/vpsfreecz/vpsadminos/blob/754f708a78520c56897d98f846363410bc24c869/os/lib/nixos-container/vpsadminos.nix#L27-L29) I am importing but weirdly, neither of those seem to have changed:

https://github.com/NixOS/nixpkgs/blob/3cbb02087b4c2dfc3be664d7152cec51765e53ef/nixos/modules/virtualisation/container-config.nix
https://github.com/NixOS/nixpkgs/blob/3cbb02087b4c2dfc3be664d7152cec51765e53ef/nixos/modules/system/boot/loader/init-script/init-script.nix

### Steps To Reproduce

Run `nixos-rebuild build-vm -I nixpkgs=$PWD -I nixos-config=<(echo '{ ... }: { boot.isContainer = true; boot.loader.initScript.enable = true; }')`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155839
