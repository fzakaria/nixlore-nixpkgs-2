From: "gautaz" <gautaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim module: Filetype seems detected by filetype.lua but is not applied
Date: Wed, 10 May 2023 07:01:53 +0000
Message-ID: <230649.c1541456326@nixpkgs.nixlore.dev>
In-Reply-To: <230649@nixpkgs.nixlore.dev>
References: <230649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230649#issuecomment-1541456326
X-GitHub-Login: gautaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I'd like to thanks both of you for the details :slightly_smiling_face:.
Sorry for lagging, I started having a tooth ache and I am not thinking straight lately.

The environment which is currently reproducing the issue on my side is `neovim` installed through the [home-manager](https://github.com/nix-community/home-manager). My configuration is available [here](https://github.com/gautaz/phoenix/blob/main/homes/del/neovim.nix).
I am also reproducing the issue with a more recent version of vim by using the `home-manager` [programs.neovim.package attribute](https://nix-community.github.io/home-manager/options.html#opt-programs.neovim.package):

```nix
{
    package = pkgs.neovim-unwrapped.overrideAttrs (_: {
      src = pkgs.fetchgit {
        url = "https://github.com/neovim/neovim.git";
        rev = "1cbfed03c249e7f9e67d59566fbabe46f7f7f1f9";
        sha256 = "sha256-vCXNslj3Og24Twtri7vvg2OANj0ok3OxtdUw1WIrw/0=";
      };
    });
}
```

I guess that in both cases, this must be close to the pristine derivation from `nixpkgs`.

@teto I am not sure to understand what you intended to say about `echo $VIMRUNTIME`, would you mind developing a bit?

@doronbehar I haven't tried yet `neovim` installed directly from `nixpkgs`, this will probably be my next step (I tend to prefer installing user packages from `home-manager` as all my workstations were not NixOS based at one time).
I will also poke a bit with the different cmake flags within the `home-manager` derivation to see if one of them can work around the issue.
