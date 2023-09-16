From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 2.1.13 -> 2.2.0-rc4
Date: Sat, 16 Sep 2023 19:16:47 +0000
Message-ID: <246163.c1722297449@nixpkgs.nixlore.dev>
In-Reply-To: <246163@nixpkgs.nixlore.dev>
References: <246163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246163#issuecomment-1722297449
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I narrowed it down to the `zfsutil` filesystem option when used on a filesystem needed for boot (e.g. /, /nix).

Here's a pared down config that will fail:

```
nixosConfigurations.testzfs = inputs.nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          (inputs.nixpkgs + "/nixos/modules/profiles/qemu-guest.nix")
          {
            boot.zfs.enableUnstable = true;
            boot.supportedFilesystems = ["zfs"];
            networking.hostId = "12345678";
            fileSystems."/" = {
              device = "zpool/nixos/root";
              fsType = "zfs";
              options = ["zfsutil" "X-mount.mkdir"];
            };
            boot.loader.systemd-boot.enable = true;
          }
        ];
      };
```
