From: "pickfire" <pickfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bison: Test failures while building with qemu-binfmt (e.g. armv7l-linux)
Date: Sat, 05 Mar 2022 15:57:07 +0000
Message-ID: <154308.c1059787302@nixpkgs.nixlore.dev>
In-Reply-To: <154308@nixpkgs.nixlore.dev>
References: <154308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154308#issuecomment-1059787302
X-GitHub-Login: pickfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not try using binfmt qemu (not trying it since I am kinda reluctant to tweak the defaults for https://www.kernel.org/doc/html/v4.14/admin-guide/binfmt-misc.html), lI tried building using cross but it still failed with the same error.

To reproduce:
Context, I built this on arch linux with a patched busybox https://bugs.archlinux.org/task/73998 and building for raspberry pi 2. (below took me roughly 3-5 hours to get to the failure on my laptop)
1. Have `flake.nix`
```nix
{
  description = "Example";
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  outputs = { self, nixpkgs }: rec {
    nixosConfigurations.rpi2 = nixpkgs.lib.nixosSystem {
      system = "armv7l-linux";
      modules = [
        "${nixpkgs}/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix"
        {
          nixpkgs.config.allowUnsupportedSystem = true;
          nixpkgs.crossSystem.system = "armv7l-linux";
          # nixpkgs.overlays = [(self: super: {
          #   liburing = super.liburing.overrideAttrs (old: {
          #     postInstall = ''
          #       # Copy the examples into $bin. Most reverse dependency of this package should
          #       # reference only the $out output
          #       mkdir -p $bin/bin
          #       cp ./examples/io_uring-cp examples/io_uring-test $bin/bin
          #       cp ./examples/link-cp $bin/bin/io_uring-link-cp
          #       cp ./examples/ucontext-cp $bin/bin/io_uring-ucontext-cp || true
          #     '';
          #   });
          # })];
          users.extraUsers.root.openssh.authorizedKeys.keys = [
            "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJjFZ141827Ow4fSCYL7SaRlsCI93cGbcfhRgQODcYes ivan@mi"
          ];
        }
      ];
    };
    images.rpi2 = nixosConfigurations.rpi2.config.system.build.sdImage;
  };
}
```
2. `git add flake.nix`
3. `nix build .#images.rpi2`
4. `nix log /nix/store/6lkl3npvpvr81m6x5if4aapg43gh9bwl-bison-3.8.2.drv` output
[bison-3.8.2-log.txt](https://github.com/NixOS/nixpkgs/files/8190836/bison-3.8.2-log.txt)
