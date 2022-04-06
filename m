From: "a9b3" <a9b3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builder for '/nix/store/5j3l8lpk4s6l80bw9jip3x0pld1kgfj4-luv-1.43.0-0.drv' failed with exit code 1;
Date: Wed, 06 Apr 2022 21:06:35 +0000
Message-ID: <167573.c1090807535@nixpkgs.nixlore.dev>
In-Reply-To: <167573@nixpkgs.nixlore.dev>
References: <167573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167573#issuecomment-1090807535
X-GitHub-Login: a9b3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah i see that makes sense, thanks for the help

With this configuration it works :)
```
{ config, pkgs, ... }:

{
   home.packages = [pkgs.neovim];
}
```

but for some reason this doesn't

```
{ config, pkgs, ... }:

{
   programs.neovim = {
    enable = true;
    withPython3 = true;
    package = pkgs.neovim;
  };
}
```

it results in this error

```
Creating initial Home Manager generation...

these 5 derivations will be built:
  /nix/store/ivjwgn534b90k540gs5rja47jsl256fx-neovim-0.6.1.drv
  /nix/store/74r42yjfwlkz2q1xwbpfz1mii8pjqch8-home-manager-path.drv
  /nix/store/i5450av6g9yi1zs4gy06ljas3awq33ah-home-manager-fonts.drv
  /nix/store/3cwk5ql14rwbgrjlp94xbcdmqx74782g-activation-script.drv
  /nix/store/h2v1p6ryfawjq4abhdc0n3nmqmj5934p-home-manager-generation.drv
building '/nix/store/ivjwgn534b90k540gs5rja47jsl256fx-neovim-0.6.1.drv'...
/nix/store/0pyviwkwqv7q4zx4dx5hx92clr0b2hz2-hook/nix-support/setup-hook: line 109: /nix/store/6y1m04wxswi05hjz7gwwlnw90xp0szyb-neovim-0.6.1/bin/nvim-python3: Permission denied
error: builder for '/nix/store/ivjwgn534b90k540gs5rja47jsl256fx-neovim-0.6.1.drv' failed with exit code 1;
       last 1 log lines:
       > /nix/store/0pyviwkwqv7q4zx4dx5hx92clr0b2hz2-hook/nix-support/setup-hook: line 109: /nix/store/6y1m04wxswi05hjz7gwwlnw90xp0szyb-neovim-0.6.1/bin/nvim-python3: Permission denied
       For full logs, run 'nix log /nix/store/ivjwgn534b90k540gs5rja47jsl256fx-neovim-0.6.1.drv'.
error: 1 dependencies of derivation '/nix/store/i5450av6g9yi1zs4gy06ljas3awq33ah-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/74r42yjfwlkz2q1xwbpfz1mii8pjqch8-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h2v1p6ryfawjq4abhdc0n3nmqmj5934p-home-manager-generation.drv' failed to build
```

@teto Would you kindly point me towards where you think this issues might be? Maybe the problems lies in home-manager 🤔
