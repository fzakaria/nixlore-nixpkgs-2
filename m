From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Liquibase should use `LiquibaseCommandLine` rather than `Main`
Date: Tue, 29 Mar 2022 08:47:24 +0000
Message-ID: <166208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166208
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`Main` was deprecated in favor of `LiquibaseCommandLine`, so we should update the Nix package accordingly.
Until then, Liquibase does not provide any help in CLI.

### Steps To Reproduce
Steps to reproduce the behavior:
1. The Liquibase Nix package calls `Main`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/database/liquibase/default.nix#L54
2. `Main` was deprecated in favor of `LiquibaseCommandLine`, cf https://www.javadoc.io/doc/org.liquibase/liquibase-core/4.8.0/liquibase/integration/commandline/Main.html
3. When running `liquibase` or `liquibase --help` from the CLI with the current Nixpkgs Liquibase package, the only output is about this deprecation, and no help is provided to the user:
```shell
$ nix-shell -p liquibase
> liquibase --version
####################################################
##   _     _             _ _                      ##
##  | |   (_)           (_) |                     ##
##  | |    _  __ _ _   _ _| |__   __ _ ___  ___   ##
##  | |   | |/ _` | | | | | '_ \ / _` / __|/ _ \  ##
##  | |___| | (_| | |_| | | |_) | (_| \__ \  __/  ##
##  \_____/_|\__, |\__,_|_|_.__/ \__,_|___/\___|  ##
##              | |                               ##
##              |_|                               ##
##                                                ##
##  Get documentation at docs.liquibase.com       ##
##  Get certified courses at learn.liquibase.com  ##
##  Free schema change activity reports at        ##
##      https://hub.liquibase.com                 ##
##                                                ##
####################################################
Starting Liquibase at 10:38:15 (version 4.8.0 #1581 built at 2022-02-18 21:43+0000)
Liquibase Version: 4.8.0
Liquibase Community 4.8.0 by Liquibase
Running Java under /nix/store/f7fbh6afmvf8spkg8h30c1s0ddi7kqc5-openjdk-17.0.1+12/lib/openjdk (Version 17.0.1)
> liquibase
Help not available when running liquibase.integration.commandline.Main directly. Use liquibase.integration.commandline.LiquibaseCommandLine
> liquibase --help
Help not available when running liquibase.integration.commandline.Main directly. Use liquibase.integration.commandline.LiquibaseCommandLine
```

### Additional context
I think this "Not displaying any useful help" was changed after version 4.4.3 (either 4.7.1 or 4.8.0), i.e. only recent Nixpkgs version (after commit 64e7f299d0a5e7240226ae788cee1c70938b951c from February 12) have this problem.

### Notify maintainers
@r-ryantm (not tagged as `maintaner` per se, but you are the closest to a maintainer based on Git history :sweat_smile: )

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.10, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - channels(root): `"nixos-22.05pre338278.b0bf5f888d3"`
 - channels(sir4ur0n): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
But the Nix channel is not relevant as I reproduced using a fresh Nix flake.

`flake.nix`:
```nix
{
  description = "Liquibase";

  inputs = { nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable"; };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      devShell.${system} = pkgs.mkShell {
        buildInputs =
          [ pkgs.liquibase ];
      };

    };
}
```

`flake.lock`:
```json
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1648219316,
        "narHash": "sha256-Ctij+dOi0ZZIfX5eMhgwugfvB+WZSrvVNAyAuANOsnQ=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "30d3d79b7d3607d56546dd2a6b49e156ba0ec634",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixpkgs-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166208
