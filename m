From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple `allowUnfreePredicate`s should compose with `or`
Date: Tue, 06 Jun 2023 20:42:39 +0000
Message-ID: <197325.c1579420085@nixpkgs.nixlore.dev>
In-Reply-To: <197325@nixpkgs.nixlore.dev>
References: <197325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197325#issuecomment-1579420085
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use this module:

```nix
{ lib, config, ... }:
{
  options = with lib; {
    nixpkgs.allowUnfreePackages = mkOption {
      type = with types; listOf str;
      default = [];
      example = [ "steam" "steam-original" ];
    };
  };

  config = {
    nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) config.nixpkgs.allowUnfreePackages;
  };
}
```

I have `nixpkgs.allowUnfreePackages` declared in multiple modules, and they merge just fine.
