From: "carlthome" <carlthome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox: No module named 'gi'
Date: Sun, 11 Jun 2023 16:10:39 +0000
Message-ID: <235345.c1586233679@nixpkgs.nixlore.dev>
In-Reply-To: <235345@nixpkgs.nixlore.dev>
References: <235345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235345#issuecomment-1586233679
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backticks for easier skimming:
```nix
{ config, lib, pkgs, ... }:

let
  cfg = config.hoeg.programs.dropbox;

  inherit (lib)
    mkEnableOption mkIf mkMerge mkOption types;

  commonServiceConfig = {
    KillMode = "control-group"; # dropbox upstream recommends process
    NotifyAccess = "main";
    Restart = "on-failure";
    PrivateTmp = true;
    ProtectSystem = "strict";
    Nice = 10;
    Slice = "background.slice";
  };

  environment = {
    HOME = "%h";
  };

  wantedBy = [ "graphical-session.target" ];

  ini = pkgs.formats.ini { };

  defaultKeyring = "keyring.backends.kwallet.DBusKeyring";
  # defaultKeyring = "automatic";
  # defaultKeyring = "keyring.backends.SecretService.Keyring";

  maestralIni = ini.generate "maestral-override.ini" {
    app = {
      # if we pass a bool here, it will end up as false which makes maestral blow up
      analytics = "False";
      notification_level = 30; # SYNCISSUE
      update_notification_interval = 0;
    };

    # kwallet has support for SecretService, but it doesn't seem to work
    auth = {
      keyring = defaultKeyring;
    };
  };

  keyringIni = ini.generate "keyringrc.cfg" {
    backend.default-keyring = defaultKeyring;
  };

in
{
  meta.maintainers = with lib.maintainers; [ peterhoeg ];

  options.hoeg.programs.dropbox = {
    enable = mkEnableOption "Dropbox/Maestral";

    preferMaestral = mkOption {
      description = "Prefer maestral";
      type = types.bool;
      default = true;
    };

    runGUI = mkEnableOption "Run GUI tool";

    folderPath = mkOption {
      description = "Path to local dropbox folder";
      type = types.nullOr types.str;
      default = null;
    };
  };

  config = mkIf cfg.enable (mkMerge [
    (mkIf cfg.preferMaestral {
      environment.systemPackages = [
        (pkgs.maestral.overrideAttrs (old: {
          # doCheck = false;
        }))
      ];

      systemd.user.services = {
        maestral = rec {
          description = "Maestral - OpenSource Dropbox client";
          conflicts = [ "dropbox.service" ];
          restartTriggers = [ maestralIni ];
          wants = [ ]; # [ "kwalletd5.service" ];
          # we need kwallet to be running before maestral can fetch the auth
          # token, so we *need* this to be a graphical session
          after = wantedBy ++ wants;
          inherit environment wantedBy;

          unitConfig = {
            ConditionUser = "!@system";
            ConditionPathExists = [
              "%h/.config/maestral/maestral.ini"
              # do not set this here as each machine has its own path and thus sets it itself
            ] ++ lib.optional (cfg.folderPath != null) cfg.folderPath;
          };

          serviceConfig = with pkgs; (
            commonServiceConfig // {
              Type = "notify";
              ExecStartPre = "/bin/sh -c '${pkgs.crudini}/bin/crudini --merge $HOME/.config/maestral/maestral.ini < ${maestralIni}'";
              ExecStart = "${lib.getBin maestral}/bin/maestral start --foreground";
              ExecStop = "${lib.getBin maestral}/bin/maestral stop";
              # ExecStopPost = ''/bin/sh -c "test "$SERVICE_RESULT" != "success" && ${pkgs.libnotify}/bin/notify-send Maestral 'Daemon failed'"'';
              ExecReload = "${lib.getBin coreutils}/bin/kill -HUP $MAINPID";
              EnvironmentFile = "-%t/keys/maestral";
              WatchdogSec = "60s";
              RuntimeDirectory = "maestral";
            }
          );
        };
      };
    })

    (mkIf (! cfg.preferMaestral) {
      networking.firewall = {
        allowedTCPPorts = [ 17500 ];
        allowedUDPPorts = [ 17500 ];
      };

      environment.systemPackages = [ pkgs.dropbox-cli ];

      systemd.user.services.dropbox = rec {
        description = "Dropbox";
        after = wants ++ wantedBy;
        wants = [ "xembed-sni-proxy.service" ];
        conflicts = [ "maestral.service" "maestral-gui.service" ];
        inherit environment wantedBy;

        unitConfig = {
          ConditionPathExists = mkIf (cfg.folderPath != null) cfg.folderPath;
          ConditionUser = "!@system";
        };

        serviceConfig = with pkgs; (
          commonServiceConfig // {
            ExecStart = "${lib.getBin dropbox}/bin/dropbox";
            ExecReload = "${lib.getBin coreutils}/bin/kill -HUP $MAINPID";
          }
        );
      };
    })
  ]);
}
```
