From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Mon, 26 Dec 2022 03:41:43 +0000
Message-ID: <180469.c1364851146@nixpkgs.nixlore.dev>
In-Reply-To: <180469@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#issuecomment-1364851146
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my attempt at adapting the aforementioned module to support multiple instances, which is a requirement for multiple domains:

```nix
# Based on https://gitlab.com/LongerHV/nixos-configuration/-/blob/3caea34bbe670b772aad8a1f3890665df509accb/modules/nixos/authelia.nix.

{ config, pkgs, lib, ... }:

let cfg = config.services.authelia;
in {
  options.services.authelia = {
    instances = lib.mkOption {
      type = with lib.types;
        attrsOf (submodule ({ name, ... }: {
          options = {
            enable = lib.mkEnableOption "Authelia instance";
            name = lib.mkOption {
              type = with lib.types; str;
              default = name;
            };
            package = lib.mkOption {
              default = pkgs.authelia;
              type = with lib.types; package;
            };
            environment = lib.mkOption {
              type = with lib.types; attrs;
              default = { };
            };
            settings = lib.mkOption {
              type = with lib.types; attrs;
              default = { };
            };
            settingsFile = lib.mkOption {
              type = with lib.types; str;
              default = "";
            };
            user = lib.mkOption {
              default = "authelia-${name}";
              type = with lib.types; str;
            };
            group = lib.mkOption {
              default = "authelia-${name}";
              type = with lib.types; str;
            };
          };
        }));
    };
  };

  config = let
    mkInstanceServiceConfig = instance: {
      description = "Authelia SSO service";
      wantedBy = [ "multi-user.target" ];
      after = [ "network.target" ];
      path = [ instance.package ];
      script = let
        generatedConfigArgument = lib.optionalString (instance.settings != { })
          "--config ${
            (pkgs.formats.yaml { }).generate "configuration.yaml"
            instance.settings
          }";
        configFileArgument = lib.optionalString (instance.settingsFile != "")
          "--config ${instance.settingsFile}";
      in "authelia ${generatedConfigArgument} ${configFileArgument}";
      serviceConfig = {
        User = instance.user;
        Group = instance.group;
      };
      inherit (instance) environment;
    };
    mkInstanceUsersConfig = instance: {
      groups."authelia-${instance.name}" =
        lib.mkIf (instance.group == "authelia-${instance.name}") {
          name = "authelia-${instance.name}";
        };
      users."authelia-${instance.name}" =
        lib.mkIf (instance.user == "authelia-${instance.name}") {
          name = "authelia-${instance.name}";
          isSystemUser = true;
          group = instance.group;
        };
    };
  in {
    systemd.services = lib.mkMerge (map (instance:
      lib.mkIf instance.enable {
        "authelia-${instance.name}" = mkInstanceServiceConfig instance;
      }) (builtins.attrValues cfg.instances));
    users = lib.mkMerge
      (map (instance: lib.mkIf instance.enable (mkInstanceUsersConfig instance))
        (builtins.attrValues cfg.instances));
  };
}
```
