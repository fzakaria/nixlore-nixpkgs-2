From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation-time checking of systemd units
Date: Tue, 04 Jan 2022 19:54:35 +0000
Message-ID: <153369.c1005124929@nixpkgs.nixlore.dev>
In-Reply-To: <153369@nixpkgs.nixlore.dev>
References: <153369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153369#issuecomment-1005124929
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following is a module, when imported in a submodule, sets the name of the unit to the name which is used to name the attribute set:
```nix
{ name, lib, ... }: {
   options.unitName = lib.mkOption {
     type = lib.types.str;
     example = "<name>";
     description = ''
       Name of the unit, without suffix like ".service"
     '';
   };
   config.unitName = lib.mkDefault name;
}
```
Note, `config._module.args.name` exists. but using it is not as nice as having a named argument like `{ name, ... }:`.
Setting `default = config. ...` should be avoided, and `mkDefault` should be preferred to avoid evaluating the configuration when generating the documentation.
