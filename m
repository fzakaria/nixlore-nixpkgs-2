From: "zarthross" <zarthross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple `allowUnfreePredicate`s should compose with `or`
Date: Mon, 07 Nov 2022 00:18:58 +0000
Message-ID: <197325.c1304940413@nixpkgs.nixlore.dev>
In-Reply-To: <197325@nixpkgs.nixlore.dev>
References: <197325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197325#issuecomment-1304940413
X-GitHub-Login: zarthross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: I think this is a bit cumbersome as well.  

I worked around this by creating this module:

```nix
{ config, pkgs, nixpkgs, lib, ... }:

let
  inherit (lib) mkOption types;
  cfg = config.allowedUnfreePackagesRegexs;
in {
  options = {
    allowedUnfreePackagesRegexs = mkOption {
      default = [ ];
      type = types.listOf types.str;
      description = "List of unfree packages allowed to be installed";
      example = lib.literalExpression ''[ "steam" ]'';
    };
  };

  config = {
    nixpkgs.config.allowUnfreePredicate = pkg:
      let pkgName = (lib.getName pkg);
          matchPackges = (reg: ! builtins.isNull (builtins.match reg pkgName));
      in
        builtins.any matchPackges cfg;
  };
}
```

and then I can use it like this:
```nix
allowedUnfreePackagesRegexs = [ "slack" "discord" ]; 
# in another config file:
allowedUnfreePackagesRegexs = ["nvidia-.*"];
```
