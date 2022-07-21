From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adding `ModuleBuildTiny` to `perlPackages.HTTPDaemon` regressed the cross-compilation of aarch64 iso
Date: Thu, 21 Jul 2022 01:27:56 +0000
Message-ID: <182287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182287
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding ModuleBuildTiny to perlPackages.HTTPDaemon regressed the cross-compilation of aarch64 iso

```
perl5.34.1-File-ShareDir> Can't load module IO, dynamic loading not available in this perl.
perl5.34.1-File-ShareDir>   (You may need to build a new perl executable which either supports
perl5.34.1-File-ShareDir>   dynamic loading or has the IO module statically linked into it.)
perl5.34.1-File-ShareDir>  at /nix/store/8i0lwxcrdwdacl9sr3na04mhikcw1q0g-perl-aarch64-unknown-linux-gnu-5.34.1/lib/perl5/5.34.1/aarch64-linux/IO/Handle.pm line 268.
perl5.34.1-File-ShareDir> Compilation failed in require at /nix/store/8i0lwxcrdwdacl9sr3na04mhikcw1q0g-perl-aarch64-unknown-linux-gnu-5.34.1/lib/perl5/5.34.1/aarch64-linux/IO/Handle.pm line 268.
perl5.34.1-File-ShareDir> BEGIN failed--compilation aborted at /nix/store/8i0lwxcrdwdacl9sr3na04mhikcw1q0g-perl-aarch64-unknown-linux-gnu-5.34.1/lib/perl5/5.34.1/aarch64-linux/IO/Handle.pm line 268.
perl5.34.1-File-ShareDir> Compilation failed in require at /nix/store/8i0lwxcrdwdacl9sr3na04mhikcw1q0g-perl-aarch64-unknown-linux-gnu-5.34.1/lib/perl5/5.34.1/aarch64-linux/IO/Seekable.pm line 100.
perl5.34.1-File-ShareDir> BEGIN failed--compilation aborted at /nix/store/8i0lwxcrdwdacl9sr3na04mhikcw1q0g-perl-aarch64-unknown-linux-gnu-5.34.1/lib/perl5/5.34.1/aarch64-linux/IO/Seekable.pm line 100.
perl5.34.1-File-ShareDir> Compilation failed in require at /nix/store/8i0lwxcrdwdacl9sr3na04mhikcw1q0g-perl-aarch64-unknown-linux-gnu-5.34.1/lib/perl5/5.34.1/aarch64-linux/IO/File.pm line 132.
perl5.34.1-File-ShareDir> BEGIN failed--compilation aborted at /nix/store/8i0lwxcrdwdacl9sr3na04mhikcw1q0g-perl-aarch64-unknown-linux-gnu-5.34.1/lib/perl5/5.34.1/aarch64-linux/IO/File.pm line 132.
perl5.34.1-File-ShareDir> Compilation failed in require at inc/latest/private.pm line 10.
perl5.34.1-File-ShareDir> BEGIN failed--compilation aborted at inc/latest/private.pm line 10.
perl5.34.1-File-ShareDir> Compilation failed in require at inc/latest.pm line 5.
perl5.34.1-File-ShareDir> Compilation failed in require at Makefile.PL line 18.
perl5.34.1-File-ShareDir> BEGIN failed--compilation aborted at Makefile.PL line 18.
```

```
$ nix why-depends ".#nixosConfigurations.cross-vm.config.system.build.sdImage" "/nix/store/l3hpy9zxgdasynii3n2zi7hcwawd98pd-perl5.34.1-File-ShareDir-1.118-aarch64-unknown-linux-gnu.drv" --derivation
/nix/store/anmi6cx0lbq7g20a082fnkpccywwkigd-nixos-sd-image-22.11.20220721.f09c360-aarch64-linux.img-aarch64-unknown-linux-gnu.drv
└───/nix/store/2zk1f55hbr4f4rgn81lrqs52j0psn290-ext4-fs.img.zst-aarch64-unknown-linux-gnu.drv
    └───/nix/store/dkvg9ikxz1pdklqp4r8xcj8f2a233vhn-nixos-system-nixos-22.11.20220721.f09c360.drv
        └───/nix/store/b0kwn69sswbk3fwf0081fkvq8hq0bvp4-perl-aarch64-unknown-linux-gnu-5.34.1-env.drv
            └───/nix/store/b34582k94bbh4wflb5y1gzm62i2jahma-perl5.34.1-HTTP-Daemon-6.14-aarch64-unknown-linux-gnu.drv
                └───/nix/store/lshjfyw5mn0kzbfqlhiyn20szyrsxjq4-perl5.34.1-Module-Build-Tiny-0.039-aarch64-unknown-linux-gnu.drv
                    └───/nix/store/l3hpy9zxgdasynii3n2zi7hcwawd98pd-perl5.34.1-File-ShareDir-1.118-aarch64-unknown-linux-gnu.drv
```

```nix
{
  description = "cross-compile the sd-image-aarch64 on x86_64-linux to aarch64-multiplatform";
  inputs = {
    #nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    #nixpkgs.url = "/home/artturin/nixgits/my-nixpkgs/.worktree/1";
    nixpkgs.url = "/home/artturin/nixgits/my-nixpkgs";
  };

  outputs = { self, nixpkgs }: {

    nixosConfigurations.cross-vm = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ({ pkgs, lib, modulesPath, ... }: {
          nixpkgs = {
            crossSystem = lib.systems.examples.aarch64-multiplatform;
          };

          imports = [ (modulesPath + "/installer/sd-card/sd-image-aarch64.nix") ];

          # very heavy to build
          boot.kernelPatches = [
            {
              name = "no-debug-info";
              patch = null;
              extraConfig = ''
                DEBUG_INFO n
              '';
            }
          ];

          users.mutableUsers = false;
          users.users.root = {
            password = "root";
          };
          users.users.user = {
            password = "user";
            isNormalUser = true;
            extraGroups = [ "wheel" ];
          };
          system.stateVersion = "22.05";
        })
      ];
    };

    packages.x86_64-linux.default = self.nixosConfigurations.cross-vm.config.system.build.sdImage;
    packages.x86_64-linux.vm = self.nixosConfigurations.cross-vm.config.system.build.vm;
    apps.x86_64-linux.vm = {
      type = "app";
      program = "${self.defaultPackage.x86_64-linux}/bin/run-nixos-vm-cross";
    };
  };
}
```

_Originally posted by @Artturin in https://github.com/NixOS/nixpkgs/issues/181632#issuecomment-1190933349_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182287
