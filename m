From: "cherryblossom000" <cherryblossom000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.ipython is failing on x86_64-darwin (master)
Date: Wed, 16 Feb 2022 10:15:10 +0000
Message-ID: <160133.c1041327492@nixpkgs.nixlore.dev>
In-Reply-To: <160133@nixpkgs.nixlore.dev>
References: <160133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160133#issuecomment-1041327492
X-GitHub-Login: cherryblossom000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also noticed the same problem when tried to deploy my updated home-manager config. The way I fixed it was this:
> 
> ```nix
>   mypython3 = let
>     packageOverrides = self: super: {
>       ipython = super.ipython.overridePythonAttrs(old: rec {
>         preCheck = old.preCheck + pkgs.lib.optionalString super.stdenv.isDarwin ''
>           # Fake the impure dependencies pbpaste and pbcopy
>           echo "#!${pkgs.stdenv.shell}" > pbcopy
>           echo "#!${pkgs.stdenv.shell}" > pbpaste
>           chmod a+x pbcopy pbpaste
>           export PATH=$(pwd):$PATH
>         '';
>       });
>     };
>   in pkgs.python3.override {inherit packageOverrides; self = mypython3;};
> ```
> 
> I noticed pandas uses the same "trick".

As an [overlay](https://nixos.org/manual/nixpkgs/stable/#chap-overlays):

```nix
let ipythonFix = self: super: {
  python3 = super.python3.override {
    packageOverrides = pySelf: pySuper: {
      ipython = pySuper.ipython.overridePythonAttrs (old: {
        preCheck = old.preCheck + super.lib.optionalString super.stdenv.isDarwin ''
          echo '#!${pkgs.stdenv.shell}' > pbcopy
          chmod a+x pbcopy
          cp pbcopy pbpaste
          export PATH="$(pwd)''${PATH:+":$PATH"}"
        '';
      });
    };
    self = self.python3;
  };
};

in

# If you're using nix-darwin (in ~/.nixpkgs/darwin-configuration.nix):
{
  nixpkgs.overlays = [ipythonFix];
  # If you're using nix-darwin with home-manager
  home-manager.users.username = { config, pkgs, ... }: {
    nixpkgs.overlays = [ipythonFix];
  };
}

# Otherwise (in ~/.config/nixpkgs/overlays.nix):
[ipythonFix]
```
