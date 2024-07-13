From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS's systemd abstraction doesn't work with systemd template units
Date: Sat, 13 Jul 2024 22:48:08 +0000
Message-ID: <135557.c2227123422@nixpkgs.nixlore.dev>
In-Reply-To: <135557@nixpkgs.nixlore.dev>
References: <135557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135557#issuecomment-2227123422
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that example works anymore and we might be looking at a regression here. As in if I copy&paste this the `foo@example` job is not started on system boot but rather displayed in `systemctl status foo@example.service` as `dead`. The corresponding service file does not have an exec line or anything other than environment definitions:
```shell
$ cat /etc/systemd/system/foo@example.service.d/overrides.conf 
[Unit]

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/9dij3pl4dkdxmxhasjw1pa9hzqv4rjlp-glibc-locales-2.39-52/lib/locale/locale-archive"
Environment="PATH=/nix/store/ysqx2xfzygv2rxl7nxnw48276z5ckppn-coreutils-9.5/bin:/nix/store/36rvynxwln7iz0qq3k1v3r1mna8bma8s-fi"
Environment="TZDIR=/nix/store/jyh52p2cxrjn8r4ywdv2am5pjkj1xcqa-tzdata-2024a/share/zoneinfo"
```
---

Reproduction:
![image](https://github.com/user-attachments/assets/5b120888-7c7a-4cc1-8cbf-791f4a8991bc)
```nix
# build with: nix-build <this file>
# then run: result/bin/run-nixos-vm
let
  configuration = 
    { pkgs, lib, config, ... }:
    {
      systemd.services."foo@" = {
        scriptArgs = "%i";
        script = ''
          echo "$1"
        '';
      };

      systemd.services."foo@example" = {
        overrideStrategy = "asDropin";
      };

      services.getty.autologinUser = "root";

      system.stateVersion = config.system.nixos.release;

      virtualisation.vmVariant = {
        virtualisation = {
          qemu.options = [ "-vga virtio" ];
          diskImage = null; # "./nixos.qcow2";
          mountHostNixStore = true;
          writableStoreUseTmpfs = false;
        };
      };

      boot.loader.grub.device = "nodev";
      fileSystems."/" = { };
    }
  ;

  commit = "a046c1202e11b62cbede5385ba64908feb7bfac4";
  source = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/${commit}.tar.gz";
  };
in
(import "${source}/nixos/lib/eval-config.nix" {
  system = "x86_64-linux";
  modules = [ configuration ];
}).config.virtualisation.vmVariant.system.build.vm
```
@ck3d @grahamc
