From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/netboot: repair testing
Date: Thu, 27 Apr 2023 21:43:08 +0000
Message-ID: <228346.c1526543747@nixpkgs.nixlore.dev>
In-Reply-To: <228346@nixpkgs.nixlore.dev>
References: <228346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228346#issuecomment-1526543747
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing with the second to last commit as instructed, my VM is still being created with a block device where AIUI there shouldn't be one:

```nix
nixosTest {
  name = "test";
  nodes.machine = {
    imports = [ nixos/modules/installer/netboot/netboot-minimal.nix ];
    virtualisation.diskImage = null;
    virtualisation.useNixStoreImage = true;
    virtualisation.mountHostNixStore = false;
  };
  testScript = "machine.fail('stat /dev/vda')"; 
}
```

It looks like `fileSystems` still ends up with /nix/store being mounted from /dev/vda.
