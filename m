From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Mon, 02 Feb 2026 10:45:56 +0000
Message-ID: <199705.c3834359796@nixpkgs.nixlore.dev>
In-Reply-To: <199705@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#issuecomment-3834359796
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just did bump into this topic when trying to use per user groups in my nixos setup. Pity that this is open for so long. 

I am wondering if an interim step could be to add an explicit assertion that the uid must be manually set? It could be enough to save anyone from accidentally running into a mix of auto-assigned uid/gid pairs, and it would give already a partial solution which is helpful until the final ones are ready.

The proposed change inspired me to make a little experiment in one of my local flakes and I came up with this:

```nix
        solitary-users = { config, lib, ... }:
          let
            nixosConfig = config;
          in {
            key = "solitary-users";

            options.users.solitaryByDefault = lib.mkOption {
              type = lib.types.bool;
              default = true;
              description = "Automatically create per-user private groups with GID matching UID";
            };

            options.users.users = lib.mkOption {
              type = lib.types.attrsOf (lib.types.submodule ({ name, config, ... }: {
                config.group = lib.mkIf
                  (config.isNormalUser && nixosConfig.users.solitaryByDefault)
                  (lib.mkOverride 999 name);
              }));
            };

            config = lib.mkIf nixosConfig.users.solitaryByDefault {
              assertions = lib.mapAttrsToList (name: user: {
                assertion = user.uid != null;
                message = "solitary-users: User '${name}' must have uid set";
              }) (lib.filterAttrs (_: u: u.isNormalUser or false) nixosConfig.users.users);

              users.groups = lib.mapAttrs' (_: user: {
                name = user.group;
                value = { gid = lib.mkDefault user.uid; };
              }) (lib.filterAttrs (_: u: u.isNormalUser or false) nixosConfig.users.users);
            };
          };
```

It seems to do the trick for my needs already, with the price that I have to configure fixed uid values.
