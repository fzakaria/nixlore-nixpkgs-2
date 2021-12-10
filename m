From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild failing: attribute 'baseModules' missing
Date: Fri, 10 Dec 2021 11:14:10 +0000
Message-ID: <148343.c990881216@nixpkgs.nixlore.dev>
In-Reply-To: <148343@nixpkgs.nixlore.dev>
References: <148343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148343#issuecomment-990881216
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if this is really fixed. I prepare a mini flake that can produce this error: https://gitlab.com/lucc/nixpkgs-issue-148343
It has two files:

flake.nix
```nix
{
  description = "A very basic flake";
  outputs = { self, nixpkgs }: {
    nixosConfigurations.foo = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [ ./module.nix ];
      extraArgs = { flake = self; };
    };
  };
}
```
and module.nix:
```nix
{ flake, ... }:
{
  boot.loader.systemd-boot.enable = true;
  fileSystems."/".device = "/dev/sda1";
  nix.registry.sys.flake = flake.inputs.nixpkgs;
}
```
When I build this flake with 
```sh
nixos-rebuild --flake gitlab:lucc/nixpkgs-issue-148343/e5f91230#foo --no-write-lock-file build --override-input nixpkgs github:nixos/nixpkgs/490d46f
```
I get 
```
warning: not writing modified lock file of flake 'gitlab:lucc/nixpkgs-issue-148343/e5f91230':
• Added input 'nixpkgs':
    'github:nixos/nixpkgs/490d46f044d3c82b4948626fa2fca5be7903434e' (2021-12-07)
building the system configuration...
warning: not writing modified lock file of flake 'gitlab:lucc/nixpkgs-issue-148343/e5f91230efe23a5d2bae3d592e04e4eef813a116':
• Added input 'nixpkgs':
    'github:nixos/nixpkgs/490d46f044d3c82b4948626fa2fca5be7903434e' (2021-12-07)
error: attribute 'flake' missing

       at /nix/store/vmv9p72c3qzgnbd85f7dmif6yppdbxwf-source/lib/modules.nix:387:28:

          386|         builtins.addErrorContext (context name)
          387|           (args.${name} or config._module.args.${name})
             |                            ^
          388|       ) (lib.functionArgs f);
(use '--show-trace' to show detailed location information)
```
490d46f is the merge of #148315 but I get the same error when overriding nixpkgs as input with current master.
