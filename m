From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZTS: ZFS Test Suite
Date: Thu, 07 Jan 2021 23:38:29 +0000
Message-ID: <108649.c756452465@nixpkgs.nixlore.dev>
In-Reply-To: <108649@nixpkgs.nixlore.dev>
References: <108649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108649#issuecomment-756452465
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A first attempt at getting this to work. It appears that the ZTS test assume a FHS at first glance, that might either require some patching or running in a FHS env (don't know if we can do that though?).

Current output is:

`zfs-tests.sh: /sbin/losetup utility must be installed`

After that some other tools might need replacing and then we'll have to see what breaks. It doesn't seem like this is as easy as I hoped, but maybe it's okay.

```nix
# nixpkgs/nixos/tests/zfs-tests.nix
import ./make-test-python.nix ({ pkgs, ... } : {
  name = "zfs-tests";
  meta = with pkgs.stdenv.lib.maintainers; {
    maintainers = [ mindavi ];
  };

  machine =
    { lib, pkgs, config, ... }:
    with lib;
    { users.users.alice = { isNormalUser = true; group = "wheel"; };
      imports = [ ./common/user-account.nix ];
      nixpkgs.overlays = [
        (self: super: {
          zfs = super.zfs.overrideAttrs (oldAttrs: {
            postPatch = (oldAttrs.postPatch or "") + ''
              substituteInPlace scripts/zfs-tests.sh \
                --replace \$STF_PATH/ksh ${pkgs.ksh}/bin/ksh
              # Patching probably required for more binaries
              # Maybe FHS environment would be better?
              echo Patched ksh to ${pkgs.ksh}/bin/ksh
              grep "This test suite requires ksh" scripts/zfs-tests.sh
            '';
          });
        })
      ];
      virtualisation.emptyDiskImages = [ 4096 ];
      security.sudo.wheelNeedsPassword = false;
      boot.kernelModules = [ "zfs" ];
      boot.supportedFilesystems = [ "zfs" ];
      environment.systemPackages = [
        pkgs.gcc
        pkgs.zfs
        pkgs.ksh
        #pkgs.gzip
        #pkgs.gunzip
      ];
      networking.hostId = "abcdef01";
      # virtualisation.writableStore = true; # may be needed for the zfs tests
    };

  testScript = ''
      start_all()
      machine.succeed("modprobe zfs", "zfs version", "id")
      machine.succeed(
          "su - alice ${pkgs.zfs}/share/zfs/zfs-tests.sh"
      )
    '';
})
```

Note that this requires that the line in the zfs package `pkgs/os-specific/linux/zfs/default.nix` that removes the tests is removed.
