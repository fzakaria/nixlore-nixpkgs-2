From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Papermc crashes due to an incompatible Java version
Date: Sat, 29 May 2021 18:06:59 +0000
Message-ID: <124772.c850874883@nixpkgs.nixlore.dev>
In-Reply-To: <124772@nixpkgs.nixlore.dev>
References: <124772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124772#issuecomment-850874883
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't reproduce with this test driver :
```nix
let
  nixpkgs = builtins.fetchTarball {
    url = "http://github.com/NixOS/nixpkgs/archive/540dccb2aeaffa9dc69bfdc41c55abd7ccc6baa3.tar.gz";
    sha256 = "1j58m811w7xxjncf36hqcjqsfj979hkfcwx9wcrm3g3zbayavapg";
  };
in
  import "${nixpkgs}/nixos/tests/make-test-python.nix" ({ pkgs, ...}: {
    system = "x86_64-linux";
    nodes.machine = { nodes, config, pkgs, ... }:
    {
      services.minecraft-server = {
        enable = true;
        eula = true;
        package = pkgs.papermc;
      };
    };
    testScript = ''
      start_all()
      machine.wait_for_unit("minecraft-server")
      print("\n\n\n\n\n\n")
      machine.succeed("systemctl status minecraft-server 1>&2")
      print("\n\n\n\n\n\n")
    '';
})
```
