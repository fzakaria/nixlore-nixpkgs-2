From: "0x241F31" <0x241F31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EdgeDB
Date: Mon, 07 Aug 2023 09:09:07 +0000
Message-ID: <179635.c1667486174@nixpkgs.nixlore.dev>
In-Reply-To: <179635@nixpkgs.nixlore.dev>
References: <179635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179635#issuecomment-1667486174
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@scotttrinh 
I almost started trying to build myself, but, after realising number of dependencies and build scripts, I abandoned this idea

Here it's sample flake for start from:
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
    };
    devshell.url = "github:numtide/devshell";
    devshell.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = {self, ...} @ inputs:
    with builtins;
    with inputs; let
      lib = inputs.nixpkgs.lib;
    in
      with lib;
        inputs.flake-parts.lib.mkFlake
        {
          inherit inputs;
          specialArgs = {inherit lib;};
        }
        {
          imports = with inputs; [
            devshell.flakeModule
          ];
          systems = ["x86_64-linux" "aarch64-darwin"];
          perSystem = {
            self',
            system,
            inputs',
            ...
          }: let
            pkgs = import nixpkgs {
              inherit system;
              overlays = [
              ];
              config.allowUnfree = true;
            };
          in {
            _module.args = {inherit pkgs;};

            # edgedb-server package
            # Example of building postgresql
            # https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/sql/postgresql/default.nix
            packages.edgedb-server = pkgs.stdenv.mkDerivation {
              name = "edgedb-server";
              nativeBuildInputs = [pkgs.zstd];
              src = ./.;
              buildPhase = ''
              '';
              installPhase = ''
                ls -a .
                mkdir $out
                mv ./* $out
              '';
            };
            # development shell
            devshells.default = {
              name = "root";
              env = [
                {
                  name = "LC_ALL";
                  value = "C";
                }
              ];
              packages = with pkgs; [
              ];
            };
          };
          # Service for NixOS
          # Example for postgres
          # https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/postgresql.nix
          flake.nixosModules.edgedb = {
            config,
            lib,
            pkgs,
            system,
            ...
          }: let
            cfg = config.services.edgedb;
            edgedbServer = self.packages.${system}.edgedb-server;
          in {
            options = {
              services.edgedb = {
                enable = mkEnableOption (lib.mdDoc "EdgeDB Server");
                package = mkOption {
                  type = types.package;
                  description = lib.mdDoc ''
                    EdgeDB package to use.
                  '';
                  default = edgedbServer;
                };
              };
            };
            config = mkIf cfg.enable {
              users.users.edgedb = {
                name = "edgedb";
                uid = 10702;
                group = "edgedb";
                description = "EdgeDB server user";
                # home = "/var/lib/edgedb";
                packages = [edgedbServer];
                isSystemUser = true;
              };
              users.groups.edgedb.gid = 10702;

              system.activationScripts.edgedb = ''
                ls -la ${edgedbServer}/
              '';

              systemd.services."edgedb@" = {
                description = "Edgedb Instace %i";
                after = ["network.target"];
                unitConfig.ConditionPathExists = "/var/lib/edgedb/%i";
                after = ["syslog.target" "network.target"];
                serviceConfig = {
                  Type = "oneshot";
                  StateDirectory = "edgedb";
                  CacheDirectory = "cache";
                };
                wantedBy = ["default.target"];
                script = ''
                  ${edgedbServer}/bin/edgedb-server --bootstrap-only ...etc
                '';
                environment = {
                  XDG_RUNTIME_DIR = "/run";
                  XDG_DATA_HOME = "/var/lib";
                  XDG_CACHE_HOME = "/var/lib/cache";
                };
              };
            };
          };
        };
}

```
