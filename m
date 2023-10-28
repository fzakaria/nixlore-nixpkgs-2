From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add ensureRoles option to ensureUsers
Date: Sat, 28 Oct 2023 06:31:46 +0000
Message-ID: <252071.c1783721613@nixpkgs.nixlore.dev>
In-Reply-To: <252071@nixpkgs.nixlore.dev>
References: <252071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252071#issuecomment-1783721613
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, then I'm not sure what the immediate path forward is here. Unfortunately, I have neither the time nor the patience to come up with a proper solution, getting it reviewed (potentially months), dealing with the inevitable bikeshedding, etc. 

I'm using this as a standalone module as it solves an actual problem I had (a backup user needing access to everything).
If this is not the right way forward, that's fine. I'll close this PR now.

Standalone module, for reference:
```nix
{ config, lib, ... }: {
  options.services.postgresql.ensureUsers = with lib; mkOption {
    type = types.listOf (types.submodule {
      options = {
        ensureRoles = mkOption {
          type = types.listOf types.str;
          default = [];
          description = lib.mdDoc ''
            Roles to ensure for the user, specified as a list of strings.

            For more information on how to specify the role, see the
            [GRANT syntax](https://www.postgresql.org/docs/current/sql-grant.html).
            The attributes are used as `GRANT ''${role}.
          '';
          example = literalExpression ''
            [
              "pg_read_all_data"
              "pg_write_all_data"
            ]
          '';
        };
      };
    });
  };

  config = {
    systemd.services.postgresql.postStart = lib.concatMapStrings (user: let
        userRoles = lib.concatStringsSep "," user.ensureRoles;
      in ''
        $PSQL -tAc 'GRANT "${userRoles}" TO "${user.name}"'
      ''
    ) (lib.filter (user: lib.length user.ensureRoles != 0) config.services.postgresql.ensureUsers);
  };
}
```
