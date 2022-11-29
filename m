From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabai: 4.0.4 -> 5.0.2
Date: Tue, 29 Nov 2022 12:46:57 +0000
Message-ID: <203504.c1330601324@nixpkgs.nixlore.dev>
In-Reply-To: <203504@nixpkgs.nixlore.dev>
References: <203504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203504#issuecomment-1330601324
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hey @IvarWithoutBones I would like to test it on my m1 mac, but I'm pretty new to nix. I'm using flakes and nix-darwin. Do I need to make an overlay to test it in my current environment? I already have the old yabai configured.
> 
> my setup: https://github.com/ShooTeX/.dotfiles

Thanks for the quick response! The best way to test this would indeed be using an overlay, here is an example on how I would do that from a flake:

```nix
{
  inputs = {
    # Use my fork of nixpkgs, with the commit fixed to the latest on this PRs branch
    ivar-nixpkgs-yabai-5_0_1.url = "github:IvarWithoutBones/nixpkgs?rev=161530fa3434ea801419a8ca33dcd97ffb8e6fee";
  };

  outputs =
    { ivar-nixpkgs-yabai-5_0_1
    }:
    {
      darwinConfigurations.foo = darwinSystem {
        modules = [{
          nixpkgs.overlays = [(self: super: {
            yabai-5_0_1 = (import ivar-nixpkgs-yabai-5_0_1 { inherit (final) system; }).yabai;
          })];
        }];
      };
    };
}
```
Then, your yabai configuration could set the `package` option to use the updated derivation:
```nix
services.yabai = {
  enable = true;
  package = pkgs.yabai-5_0_1;
};
```
