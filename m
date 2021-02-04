From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [20.09] zfs upgrade from 0.8.6 to 2.0.1 fails to mount cloned filesystems without reboot
Date: Thu, 04 Feb 2021 05:24:31 +0000
Message-ID: <111872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111872
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

After updating nixos-20.09 from 8230a316357f8f87cc4c361510453dc5d99e5fbc to
90cec09c3642b9be6699015a35e404ecb503aa0d without rebooting (ie, `nixos-rebuild switch`), zfs is unable to mount filesystems cloned from snapshots.

Attempts to mount fail with
```
cannot mount 'rpool/fs-clone': Dataset is not complete, was created by receiving a redacted zfs send stream
```
This is probably caused by using the old 0.8.6 kernel module with the new 2.0.1 userland. Rebooting will probably solve this problem by syncing the kmod version.

I don't know if this is something to be fixed in nixos so might just be a PSA, but I was surprised to see a version bump of zfs in the stable branch that caused visible breakage.

See also: https://github.com/NixOS/nixpkgs/pull/111020#issuecomment-769476009

**To Reproduce**

NixOS Test
```nix
let
  oldPkgsSrc = builtins.fetchTarball {
    url = "https://github.com/nixos/nixpkgs/archive/8230a316357f8f87cc4c361510453dc5d99e5fbc.tar.gz";
    sha256 = "0apv1k14ryc09ja8mz5i85nzyhch5cqpgppl16fl0dy4qf3q1qfs";
  };

  newPkgsSrc = builtins.fetchTarball {
    url = "https://github.com/nixos/nixpkgs/archive/90cec09c3642b9be6699015a35e404ecb503aa0d.tar.gz";
    sha256 = "0134xglcwrq8wp4mnxn6byww9pf2iipxghwpm92bdyknf79msdv1";
  };

  newPkgs = import newPkgsSrc {};

  makeZfsTest = { name, nixpkgsSrc, testScript }:
      import (nixpkgsSrc + "/nixos/tests/make-test-python.nix") ({ ... }: {
        name = "zfs-test-${name}";

        nodes = {
          node = { ... }: {
            virtualisation.emptyDiskImages = [ 1024 ];
            networking.hostId = "deadbeef";
            boot.supportedFilesystems = [ "zfs" ];
          };
        };

        testScript = ''
          node.start()
          node.wait_for_unit("multi-user.target")

          node.succeed(
              "modprobe zfs",
              "mkdir /tmp/mnt",
              "zpool create rpool /dev/vdb",
              "zfs create -o mountpoint=none rpool/fs",
              "zfs snapshot rpool/fs@snap",
              "zfs clone rpool/fs@snap rpool/fs-clone",
          )
        '' + testScript;
      });
in
  {
    # Interesting case: a machine running 20.09, upgrading to a newer version
    # of 20.09. zfs kmod is 0.8.6, zfs userland is 2.0.1.

    upgradeTest = makeZfsTest {
      name = "upgrade";
      nixpkgsSrc = oldPkgsSrc;
      testScript = ''
        node.succeed(
            "${newPkgs.zfs}/bin/zfs set mountpoint=/tmp/mnt rpool/fs-clone",
            "${newPkgs.zfs}/bin/zfs mount rpool/fs-clone || true",
            "test $(${newPkgs.zfs}/bin/zfs list -H -o mounted rpool/fs-clone) = yes",
        )
      '';
    };

    # Sanity checks: a machine booted into either the old or new version
    # of 20.09 will succeed the test.

    oldTest = makeZfsTest {
      name = "old";
      nixpkgsSrc = oldPkgsSrc;
      testScript = ''
        node.succeed(
            "zfs set mountpoint=/tmp/mnt rpool/fs-clone",
            "zfs mount rpool/fs-clone || true",
            "test $(zfs list -H -o mounted rpool/fs-clone) = yes",
        )
      '';
    };

    newTest = makeZfsTest {
      name = "new";
      nixpkgsSrc = newPkgsSrc;
      testScript = ''
        node.succeed(
            "zfs set mountpoint=/tmp/mnt rpool/fs-clone",
            "zfs mount rpool/fs-clone || true",
            "test $(zfs list -H -o mounted rpool/fs-clone) = yes",
        )
      '';
    };
  }

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111872
