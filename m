From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu-vm: add virtualisation.fileSystems to allow extra vm mounts
Date: Thu, 11 Feb 2021 10:04:08 +0000
Message-ID: <112746.c777330405@nixpkgs.nixlore.dev>
In-Reply-To: <112746@nixpkgs.nixlore.dev>
References: <112746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112746#issuecomment-777330405
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

testable with

```
(import ./nixos {
  configuration = ({ ... }: {
    users.users.root.password = "";

    services.getty.autologinUser = "root";

    virtualisation.qemu.options = [
      "-virtfs local,path=/home,security_model=none,mount_tag=testmount"
    ];

    virtualisation.fileSystems."/testmount" =
      { device = "testmount";
        fsType = "9p";
        options = [ "trans=virtio" "version=9p2000.L" ];
        neededForBoot = true;
      };
  });
}).vm
```
