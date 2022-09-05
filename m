From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Mon, 05 Sep 2022 17:40:34 +0000
Message-ID: <176025.c1237338551@nixpkgs.nixlore.dev>
In-Reply-To: <176025@nixpkgs.nixlore.dev>
References: <176025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176025#issuecomment-1237338551
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference,

Here is the version of mautrix-whatsapp.nix I use
```nix
{ config, lib, pkgs, ... }:

# See https://github.com/NixOS/nixpkgs/pull/59211
# and https://github.com/NixOS/nixpkgs/pull/176025
with lib;

let
  dataDir = "/var/lib/mautrix-whatsapp";
  registrationFile = "${dataDir}/whatsapp-registration.yaml";
  cfg = config.services.mautrix-whatsapp;
  settingsFormat = pkgs.formats.json {};
  settingsFileUnsubstituted = settingsFormat.generate "mautrix-whatsapp-config-unsubstituted.json" cfg.settings;
  settingsFile = "${dataDir}/config.json";

in {
  options.services.mautrix-whatsapp = {
    enable = mkEnableOption "Mautrix-whatsapp, a puppeting bridge between Matrix and WhatsApp.";

    settings = mkOption rec {
      apply = recursiveUpdate default;
      inherit (settingsFormat) type;

      default = {
        homeserver = {
          domain = config.services.matrix-synapse.settings.server_name;
        };
        appservice = rec {
          address = "http://localhost:${toString port}";
          hostname = "0.0.0.0";
          port = 29318;
          database = {
            type = "sqlite3";
            uri = "${dataDir}/mautrix-whatsapp.db";
          };
          id = "whatsapp";
          bot = {
            username = "whatsappbot";
            displayname = "WhatsApp bridge bot";
          };
          as_token = "";
          hs_token = "";
        };
        bridge = {
          username_template = "whatsapp_{{.}}";
          displayname_template = "{{if .BusinessName}}{{.BusinessName}}{{else if .PushName}}{{.PushName}}{{else}}{{.JID}}{{end}} (WA)";
          double_puppet_server_map = {};
          login_shared_secret_map = {};
          command_prefix = "!wa";
          permissions."*" = "relay";
          relay = {
            enabled = true;
          };
        };
        logging = {
          directory = "/var/log/mautrix-whatsapp";
          file_name_format = "{{.Date}}-{{.Index}}.log";
          file_date_format = "2006-01-02";
          # Bear in mind that the json markup language only accepts numbers in base 10,
          # so the standard chmod(1) octal notation "600" is written in config.json as 384.
          file_mode = 384;
          timestamp_format = "Jan _2, 2006 15:04:05";
          print_level = "info";
        };
      };
      example = {
        settings = {
          homeserver.address = https://matrix.myhomeserver.org;
          bridge.permissions = {
            "@admin:myhomeserver.org" = "admin";
          };
        };
      };
      description = lib.mdDoc ''
        {file}`config.yaml` configuration as a Nix attribute set.
        Configuration options should match those described in
        [example-config.yaml](https://github.com/mautrix/whatsapp/blob/master/example-config.yaml).

        Secret tokens should be specified using {option}`environmentFile`
        instead of this world-readable attribute set.
      '';
    };

    environmentFile = mkOption {
      type = types.nullOr types.path;
      default = null;
      description = lib.mdDoc ''
        File containing environment variables to be passed to the mautrix-whatsapp service,
        in which secret tokens can be specified securely by optionally defining a value for
        `MAUTRIX_WHATSAPP_BRIDGE_LOGIN_SHARED_SECRET`.
      '';
    };

    serviceDependencies = mkOption {
      type = with types; listOf str;
      default = optional config.services.matrix-synapse.enable "matrix-synapse.service";
      defaultText = literalExpression ''
        optional config.services.matrix-synapse.enable "matrix-synapse.service"
      '';
      description = lib.mdDoc ''
        List of Systemd services to require and wait for when starting the application service.
      '';
    };
  };

  config = mkIf cfg.enable {
    systemd.services.mautrix-whatsapp = {
      description = "Mautrix-WhatsApp Service - A WhatsApp bridge for Matrix";

      wantedBy = [ "multi-user.target" ];
      wants = [ "network-online.target" ] ++ cfg.serviceDependencies;
      after = [ "network-online.target" ] ++ cfg.serviceDependencies;

      preStart = ''
        [ -f '${settingsFile}' ] && rm -f '${settingsFile}'
        old_umask=$(umask)
        umask 0177
        ${pkgs.envsubst}/bin/envsubst \
          -o '${settingsFile}' \
          -i '${settingsFileUnsubstituted}'
        umask $old_umask

        # generate the appservice's registration file if absent
        if [ ! -f '${registrationFile}' ]; then
          cp '${settingsFileUnsubstituted}' '${settingsFile}'
          ${pkgs.mautrix-whatsapp}/bin/mautrix-whatsapp \
            --generate-registration \
            --config='${settingsFile}' \
            --registration='${registrationFile}'
        fi

        umask 0177
        ${pkgs.yq}/bin/yq -s '.[0].appservice.as_token = .[1].as_token
          | .[0].appservice.hs_token = .[1].hs_token
          | .[0]' '${settingsFile}' '${registrationFile}' \
          > '${settingsFile}.tmp'
        mv '${settingsFile}.tmp' '${settingsFile}'
        umask $old_umask
      '';

      serviceConfig = {
        Type = "exec";
        Restart = "on-failure";
        RestartSec = 30;

        DynamicUser = true;
        WorkingDirectory = dataDir;
        StateDirectory = baseNameOf dataDir;
        LogsDirectory  = "mautrix-whatsapp";
        UMask = 0027;
        EnvironmentFile = cfg.environmentFile;

        ExecStart = ''
          ${pkgs.mautrix-whatsapp}/bin/mautrix-whatsapp \
            --config='${settingsFile}'
        '';

        # Recommended by https://docs.mau.fi/bridges/go/setup.html
        # Optional hardening to improve security
        NoNewPrivileges = true;
        MemoryDenyWriteExecute = true;
        PrivateDevices = true;
        PrivateTmp = true;
        ProtectHome = true;
        ProtectSystem = "strict";
        ProtectControlGroups = true;
        RestrictSUIDSGID = true;
        RestrictRealtime = true;
        LockPersonality = true;
        ProtectKernelLogs = true;
        ProtectKernelTunables = true;
        ProtectHostname = true;
        ProtectKernelModules = true;
        PrivateUsers = true;
        ProtectClock = true;
        SystemCallArchitectures = "native";
        SystemCallErrorNumber = "EPERM";
        SystemCallFilter = [ "@system-service" ];
      };

      restartTriggers = [ settingsFileUnsubstituted ];
    };
  };

  meta.maintainers = with maintainers; [ Luflosi ];
}
```
And here are the relevant parts of my "configuration.nix" (though I'm using flakes in reality)
```nix
{ config, lib, pkgs, ... }: {
  # zfs create tank/enc/safe/var/lib/private/mautrix-whatsapp
  # zfs set mountpoint=legacy atime=off relatime=off tank/enc/safe/var/lib/private/mautrix-whatsapp
  fileSystems."/var/lib/private/mautrix-whatsapp" = {
    device = "tank/enc/safe/var/lib/private/mautrix-whatsapp";
    fsType = "zfs";
  };

  services.postgresql = {
    ensureUsers = lib.singleton {
      name = "mautrix_whatsapp";
      ensurePermissions = {
        "DATABASE mautrix_whatsapp" = "ALL PRIVILEGES";
      };
    };
    ensureDatabases = [
      "mautrix_whatsapp"
    ];
  };

  services.matrix-synapse.settings.app_service_config_files = [
    # The registration file is automatically generated after starting the
    # appservice for the first time.
    # cp /var/lib/mautrix-whatsapp/whatsapp-registration.yaml /var/lib/matrix-synapse/
    # chown matrix-synapse:matrix-synapse /var/lib/matrix-synapse/whatsapp-registration.yaml
    "/var/lib/matrix-synapse/whatsapp-registration.yaml"
  ];

  services.mautrix-whatsapp = {
    enable = true;

    # file containing the matrix login shared secret
    environmentFile = "/persist/secrets/mautrix-whatsapp/mautrix-whatsapp.env";

    # Full configuration reference: https://github.com/mautrix/whatsapp/blob/master/example-config.yaml
    settings = {
      # Homeserver details.
      homeserver = {
        # The address that this appservice can use to connect to the homeserver.
        address = "http://[::1]:8008";
      };

      # Application service host/registration related details.
      # Changing these values requires regeneration of the registration.
      appservice = rec {
        # The address that the homeserver can use to connect to this appservice.
        address = "http://${hostname}:${toString port}";

        # The hostname and port where this appservice should listen.
        hostname = "127.0.0.1";
        port = 29318;

        # Database config.
        database = {
          # The database type. "sqlite3" and "postgres" are supported.
          type = "postgres";

          # The database URI.
          #   SQLite: File name is enough. https://github.com/mattn/go-sqlite3#connection-string
          #   Postgres: Connection string. For example, postgres://user:password@host/database?sslmode=disable
          #             To connect via Unix socket, use something like postgres:///dbname?host=/var/run/postgresql
          uri = "postgres:///mautrix_whatsapp?host=/run/postgresql";
        };

        # The unique ID of this appservice.
        id = "whatsapp";

        # Whether or not to receive ephemeral events via appservice transactions.
        # Requires MSC2409 support (i.e. Synapse 1.22+).
        # You should disable bridge -> sync_with_custom_puppets when this is enabled.
        ephemeral_events = false;
      };

      # Bridge config
      bridge = {
        # Settings for handling history sync payloads.
        history_sync = {
          # Enable backfilling history sync payloads from WhatsApp using batch sending?
          # This requires a server with MSC2716 support, which is currently an experimental feature in synapse.
          # It can be enabled by setting experimental_features -> msc2716_enabled to true in homeserver.yaml.
          # Note that prior to Synapse 1.49, there were some bugs with the implementation, especially if using event persistence workers.
          # There are also still some issues in Synapse's federation implementation.
          backfill = true;

          # Use double puppets for backfilling?
          # In order to use this, the double puppets must be in the appservice's user ID namespace
          # (because the bridge can't use the double puppet access token with batch sending).
          # This only affects double puppets on the local server, double puppets on other servers will never be used.
          double_puppet_backfill = true;

          # Should the bridge request a full sync from the phone when logging in?
          # This bumps the size of history syncs from 3 months to 1 year.
          request_full_sync = true;
        };

        # Shared secrets for https://github.com/devture/matrix-synapse-shared-secret-auth
        #
        # If set, double puppeting will be enabled automatically for local users
        # instead of users having to find an access token and run `login-matrix`
        # manually.
        login_shared_secret_map = {
          "example.com" = "$MAUTRIX_WHATSAPP_BRIDGE_LOGIN_SHARED_SECRET";
        };

        # Should the bridge explicitly set the avatar and room name for private chat portal rooms?
        private_chat_portal_meta = true;

        # When using double puppeting, should muted chats be muted in Matrix?
        mute_bridging = true;

        # Send captions in the same message as images. This will send data compatible with both MSC2530 and MSC3552.
        # This is currently not supported in most clients.
        #caption_in_message = false;

        # End-to-bridge encryption support options.
        #
        # See https://docs.mau.fi/bridges/general/end-to-bridge-encryption.html for more info.
        encryption = {
          # Allow encryption, work in group chat rooms with e2ee enabled
          allow = true;

          # Default to encryption, force-enable encryption in all portals the bridge creates
          # This will cause the bridge bot to be in private chats for the encryption to work properly.
          # It is recommended to also set private_chat_portal_meta to true when using this.
          default = true;

          # Require encryption, drop any unencrypted messages.
          require = true;
        };

        # Settings for provisioning API
        provisioning = {
          # Shared secret for authentication. If set to "generate", a random secret will be generated,
          # or if set to "disable", the provisioning API will be disabled.
          shared_secret = "disable";
        };

        # Permissions for using the bridge.
        # Permitted values:
        #    relay - Talk through the relaybot (if enabled), no access otherwise
        #     user - Access to use the bridge to chat with a WhatsApp account.
        #    admin - User level and some additional administration tools
        # Permitted keys:
        #        * - All Matrix users
        #   domain - All users on that homeserver
        #     mxid - Specific user
        permissions = {
          "@user:example.com" = "admin";
        };
      };
      # Disable logging to file
      logging.file_name_format = null;
    };
  };
  systemd.services.mautrix-whatsapp.path = with pkgs; [
    ffmpeg # if you want to send gifs from Matrix
  ];

  systemd.services.mautrix-whatsapp = {
    startLimitBurst = 1;
    startLimitIntervalSec = 30;
  };
}
```
