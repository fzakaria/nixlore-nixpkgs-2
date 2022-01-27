From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Make `lib` more unified and overridable
Date: Thu, 27 Jan 2022 21:08:37 +0000
Message-ID: <157056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A broad attempt at fixing #156312-like issues. With this, the following flake works as expected:

```nix
{
  outputs = { nixpkgs, ... }: let
    lib = nixpkgs.lib.extend (final: prev: {
      licenses = prev.licenses // {
        sspl = prev.licenses.sspl // {
          shortName = "sspl";
        };
      };
    });
  in {
    nixosConfigurations.foo = lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix
        ({ lib, ... }: {
          nixpkgs.config.blocklistedLicenses = [ lib.licenses.sspl ];
        })
      ];
    };
  };
}
```

See each commit's description for details.

This will probably need release notes.

The type `lazyAttrsOf unspecified` for `nixpkgs.lib` is the most precise I could make it. With `attrsOf` we get warnings from trying to evaluate deprecated attributes, and with `anything` instead of `unspecified` there's a weird infinite recursion.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/157056
base-commit: 9063accddd2e68dcc71032459a58399e977374c9
