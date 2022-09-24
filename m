From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Sat, 24 Sep 2022 21:46:07 +0000
Message-ID: <180469.c1257070559@nixpkgs.nixlore.dev>
In-Reply-To: <180469@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#issuecomment-1257070559
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dump for a basic module that we've been building today. Needs work!

```nix
{ lib
, pkgs
, config
, ...
}:

let
  cfg = config.services.authelia;

  pkg = pkgs.callPackage ./package.nix { };

  format = pkgs.formats.yaml { };
  configFile = format.generate "config.yml" cfg.settings;
in
{
  options.services.authelia = with lib; {
    enable = mkEnableOption "Authelia";

    jwtSecretFile = mkOption {
      type = types.path;
      default = null;
      description = ''
        Path to your JWT secret used during identity verificaiton.
      '';
    };

    oidcIssuerPrivateKeyFile = mkOption {
      type = types.nullOr types.path;
      default = null;
      description = ''
        Path to your private key file used to encrypt OIDC JWTs.
      '';
    };

    oidcHmacSecretFile = mkOption {
      type = types.nullOr types.path;
      default = null;
      description = ''
        Path to your HMAC secret used to sign OIDC JWTs.
      '';
    };

    sessionSecretFile = mkOption {
      type = types.nullOr types.path;
      default = null;
      description = ''
        Path to your session secret. Only used when redis is used as session storage.
      '';
    };

    storageEncryptionKeyFile = mkOption {
      type = types.path;
      default = null;
      description = ''
        Path to your storage encryption key.
      '';
    };

    settings = mkOption {
      description = ''
        Your Authelia config.yml as a Nix attribute set.

        https://github.com/authelia/authelia/blob/master/config.template.yml
      '';
      type = types.submodule {
        freeformType = format.type;
        options = {
          default_2fa_method = mkOption {
            type = types.enum [ "" "totp" "webauthn" "mobile_push" ];
            default = "";
            example = "webauthn";
            description = ''
              Default 2FA method for new users and fallback for preferred but disabled methods.
            '';
          };

          server = {
            host = mkOption {
              type = types.str;
              default = "localhost";
              example = "0.0.0.0";
              description = ''
              '';
            };

            port = mkOption {
              type = types.port;
              default = 9091;
              description = ''
              '';
            };
          };

          log = {
            level = mkOption {
              type = types.enum [ "info" "debug" "trace" ];
              default = "info";
              example = "debug";
              description = ''
              '';
            };
          };
        };
      };
    };
  };

  config = lib.mkIf cfg.enable {

    environment.systemPackages = [
      pkg
    ];

    users.users.authelia = {
      isSystemUser = true;
      group = "authelia";
    };
    users.groups.authelia = {};

    systemd.services.authelia = {
      description = "Authelia authentication and authorization server";
      wantedBy = [
        "multi-user.target"
      ];
      environment = {
        AUTHELIA_JWT_SECRET_FILE = cfg.jwtSecretFile;
        AUTHELIA_STORAGE_ENCRYPTION_KEY_FILE = cfg.storageEncryptionKeyFile;
      } // lib.optionalAttrs (cfg.sessionSecretFile != null) {
        AUTHELIA_SESSION_SECRET_FILE = cfg.sessionSecretFile;
      } // lib.optionalAttrs (cfg.oidcIssuerPrivateKeyFile != null) {
        AUTHELIA_IDENTITY_PROVIDERS_OIDC_ISSUER_PRIVATE_KEY_FILE = cfg.oidcIssuerPrivateKeyFile;
        AUTHELIA_IDENTITY_PROVIDERS_OIDC_HMAC_SECRET_FILE = cfg.oidcHmacSecretFile;
      };
      serviceConfig = {
        User = "authelia";
        Group = "authelia";
        ExecStart = "${pkg}/bin/authelia --config ${configFile}";
      };
    };
  };
}
