From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It's impossible to define imports for default specialization
Date: Tue, 12 Sep 2023 11:48:41 +0000
Message-ID: <254579.c1715574058@nixpkgs.nixlore.dev>
In-Reply-To: <254579@nixpkgs.nixlore.dev>
References: <254579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254579#issuecomment-1715574058
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is untested, but I believe it should work:

```nix
{ lib, config, ... }: {
  imports = [
    ./only/default/module.nix
    ./both/module.nix
  ];
  config = {
    # The { ... } is needed!
    specialisation.nvidia.configuration = { ... }: {
      imports = [
        ./only/specialisation/module.nix
      ];

      # We use disabledModules to remove the module available from the parent config, so that only the default config uses them
      disabledModules = [
        ./only/default/module.nix
      ];

      some.only-specialised-option = true;
    };

    # We use this trick to set options only for the default
    some.only-default-option = lib.mkIf (config.specialisation != {}) true;
    some.both-option = true;
  };
}
```
