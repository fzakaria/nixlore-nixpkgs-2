From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allowUnfree is broken
Date: Fri, 06 May 2022 12:16:45 +0000
Message-ID: <171810.c1119554340@nixpkgs.nixlore.dev>
In-Reply-To: <171810@nixpkgs.nixlore.dev>
References: <171810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171810#issuecomment-1119554340
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i can't reproduce with

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/1c49b81263858c69b932da05ae63a7767b308e74";
    #nixpkgs.url = "/home/artturin/nixgits/my-nixpkgs/.worktree/smth";
  };

  outputs = inputs@{ self, nixpkgs }: {

    nixosConfigurations.vm = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ({ pkgs, ... }: {
          environment.systemPackages = with pkgs; [ discord ];
          nixpkgs.config.allowUnfree = true;
        })
      ];
    };
    packages.x86_64-linux.default = self.nixosConfigurations.vm.config.system.build.vm;
  };
}
```
