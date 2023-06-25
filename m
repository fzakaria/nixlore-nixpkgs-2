From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enabling virtualisation.useBootLoader causes the VM to hang
Date: Sun, 25 Jun 2023 14:25:24 +0000
Message-ID: <200810.c1606111662@nixpkgs.nixlore.dev>
In-Reply-To: <200810@nixpkgs.nixlore.dev>
References: <200810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200810#issuecomment-1606111662
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might not be an issue with `useBootLoader` itself but of some interaction with nixos generators. I built this minimal flake which works: 

```nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";

      pkgs = import nixpkgs {
        inherit system;
      };
    in
    {
      packages."${system}".default = (pkgs.nixos [
        ({ modulesPath, ... }: {
          imports = [
            "${modulesPath}/virtualisation/qemu-vm.nix"
          ];

          virtualisation.useBootLoader = true;
        })
      ]).vm;
    };
}
```

 You can run it with `nix run`.
