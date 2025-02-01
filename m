From: "tecosaur" <tecosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request - Kopia
Date: Sat, 01 Feb 2025 17:22:43 +0000
Message-ID: <163024.c2629035761@nixpkgs.nixlore.dev>
In-Reply-To: <163024@nixpkgs.nixlore.dev>
References: <163024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163024#issuecomment-2629035761
X-GitHub-Login: tecosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to give this a bit more attention, here's a snapshot of my WIP efforts:

service.nix
```nix
{ config, lib, options, pkgs, ... }:

with lib;

let
  cfg = config.services.kopia;
  json = pkgs.formats.json;
  mkIgnoreFile = excludes:
    pkg.writeText ".kopiaignore" (lib.concatMapStrings (s: s + "\n") excludes);
  mkIgnoreSymlink = dir: excludes:
    "L+ ${dir}/.kopiaignore - - - - ${mkIgnoreFile excludes}";
  mkPolicyFile = globalPolicy: policy:
    ${formats.generate "kopia-policy.json" globalPolicy // policy};
  kopiaPolicyType = with lib; { attrs }: types.submodule {
    freeformType = format.type;
    options = {
      retention = {
        keepLatest = mkOption {
          type = types.int;
          default = 5;
          description = "Number of latest snapshots to keep.";
        };
        keepHourly = mkOption {
          type = types.int;
          default = 48;
          description = "Number of hourly snapshots to keep.";
        };
        keepDaily = mkOption {
          type = types.int;
          default = 7;
          description = "Number of daily snapshots to keep.";
        };
        keepWeekly = mkOption {
          type = types.int;
          default = 4;
          description = "Number of weekly snapshots to keep.";
        };
        keepMonthly = mkOption {
          type = types.int;
          default = 3;
          description = "Number of monthly snapshots to keep.";
        };
        keepAnnual = mkOption {
          type = types.int;
          default = 0;
          description = "Number of yearly snapshots to keep.";
        };
      };
      files = {
        ignore = mkOption {
          type = types.listOf types.str;
          default = [ ];
          description = "List of files to ignore.";
        };
        noParentIgnore = mkOption {
          type = types.bool;
          default = false;
          description = "Do not use parent ignore files.";
        };
        ignoreDotFiles = mkOption {
          type = types.listOf types.str;
          default = [ ".gitignore" ".kopiaignore" ];
          description = "List of files to source ignore lists from.";
        };
        noParentDotFiles = mkOption {
          type = types.bool;
          default = false;
          description = "Do not use parent ignore dot files.";
        };
        ignoreCacheDirs = mkOption {
          type = types.nullOr types.bool;
          default = true;
          description = "Ignore cache directories.";
        };
        maxFileSize = mkOption {
          type = types.int;
          default = 0;
          description = "Maximum file size to include in backup.";
        };
        oneFileSystem = mkOption {
          type = types.nullOr types.bool;
          default = types.either types.bool (types.strMatching "true|false|native");
          description = "Stay in parent filesystem when finding files.";
        };
      };
      errorHandling = {
        ignoreFileErrors = mkOption {
          type = types.nullOr types.bool;
          default = false;
          description = "Ignore errors reading ignore files.";
        };
        ignoreDirectoryErrors = mkOption {
          type = types.nullOr types.bool;
          default = false;
          description = "Ignore errors reading directories.";
        };
        ignoreUnknownTypes = mkOption {
          type = types.nullOr types.bool;
          default = true;
          description = "Ignore unknown file types.";
        };
      };
      # Ignore scheduling since that's GUI only
      compression = {
        compressorName = mkOption {
          type = types.nullOr types.str;
          default = "zstd";
          description = "Name of the compressor to use.";
        };
        onlyCompress = mkOption {
          type = types.listOf types.str;
          default = [ ];
          description = "List of file extensions to compress.";
        };
        noParentOnlyCompress = mkOption {
          type = types.bool;
          default = false;
          description = "Do not use parent only compress list.";
        };
        neverCompress = mkOption {
          type = types.listOf types.str;
          default = [ ];
          description = "List of file extensions to never compress.";
        };
        noParentNeverCompress = mkOption {
          type = types.bool;
          default = false;
          description = "Do not use parent never compress list.";
        };
        minSize = mkOption {
          type = types.int;
          default = 0;
          description = "Minimum file size to compress.";
        };
        maxSize = mkOption {
          type = types.int;
          default = 0;
          description = "Maximum file size to compress.";
        };
      };
      metadataCompression = {
        compressorName = mkOption {
          type = types.nullOr types.str;
          default = null;
          description = "Name of the compressor to use.";
        };
      };
      splitter = {
        algorithm = mkOption {
          type = types.nullOr types.str;
          default = null;
          description = "Name of the splitter algorithm to use.";
        };
      };
      actions = let
        action = lib.either (types.submodule {
          options = {
            path = mkOption {
              type = types.str;
              description = "Path to the action executable";
            };
            args = mkOption {
              type = types.listOf types.str;
              default = [ ];
              description = "List of arguments to pass to the action executable";
            };
            timeout = mkOption {
              type = typef.nullOr types.int;
              default = null;
              description = "Timeout in seconds for the action";
            };
            mode = mkOption {
              type = types.nullOr types.strMatching "essential|optional|async";
              default = null;
              description = "Mode to run the action in";
            };
          };
        }) (types.submodule {
          options = {
            script = mkOption {
              type = types.str;
              description = "Script to run";
            };
            timeout = mkOption {
              type = typef.nullOr types.int;
              default = null;
              description = "Timeout in seconds for the action";
            };
            mode = mkOption {
              type = types.nullOr types.strMatching "essential|optional|async";
              default = null;
              description = "Mode to run the action in";
            };
          };
        });
      in {
        beforeFolder = action;
        afterFolder = action;
        beforeSnapshotRoot = action;
        afterSnapshotRoot = action;
      };
      osSnapshots = {
        volumeShadowCopy = {
          enable = mkOption {
            type = types.nullOr types.strMatching "never|always|when-available|inherit";
            default = false;
            description = "Enable volume shadow copy";
          };
        };
      };
      logging = {
        directories = {
          snapshotted = mkOption {
            type = types.nullOr types.int;
            default = null;
            description = "Log detail when a directory is snapshotted";
          };
          ignored = mkOption {
            type = types.nullOr types.int;
            default = null;
            description = "Log detail when a directory is ignored";
          };
        };
        entries = {
          snapshotted = mkOption {
            type = types.nullOr types.int;
            default = null;
            description = "Log detail when an entry is snapshotted";
          };
          ignored = mkOption {
            type = types.nullOr types.int;
            default = null;
            description = "Log detail when an entry is ignored";
          };
        };
      };
      upload = {
        # maxParallelSnapshots - GUI only
        maxParallelFileReads = mkOption {
          type = types.nullOr types.int;
          default = null;
          description = "Maximum number of parallel file reads";
        };
        parallelUploadAboveSize = mkOption {
          type = types.nullOr types.int;
          default = null;
          description = "Use parallel uploads above size";
        };
      };
      noParent = mkOption {
        type = types.bool;
        default = false;
        description = "Enable or disable inheriting policies from the parent";
      };
    };
  } // attrs;
  kopiaOpts = with lib; { name, ... }:
    {
      options = {
        enable = mkEnableOption name;

        name = mkOption {
          type = types.str;
          default = name;
          description = ''
            Name is used as a suffix for the service name, user, and group.
            By default it takes the value you use for `<instance>` in:
            {option}`services.kopia.<instance>`
          '';
        }

        package = lib.mkPackageOption pkgs "kopia" { };

        user = mkOption {
          type = types.str;
          default = "kopia-${name}";
          description = lib.mdDoc "User account under which backups are performed.";
        };

        group = mkOption {
          type = types.str;
          default = "kopia-${name}";
          description = lib.mdDoc "Primary group for the user.";
        };

        useSnapshot = mkOption {
          type = types.bool;
          default = true;
          description = lib.mdDoc "Use snapshot for backups.";
        };

        securityWrapper = mkOption {
          type = types.bool;
          default = true;
          description = lib.mdDoc "Enable security wrapper for Kopia binary.";
        };

        configTokenFile = mkOption {
          type = types.nullOr types.path;
          default = null;
          description = lib.mdDoc "Path to a file containing a Kopia quick-connect
        token generated by `kopia repository status -t -s`.";
        };

        globalPolicy = kopiaPolicyType {
          default = { };
          description = lib.mdDoc "Global policy settings for Kopia.";
        };

        schedule = mkOption {
          type = types.str;
          default = "daily";
          description = lib.mdDoc "Systemd OnCalendar schedule to run Kopia backups at.";
        };

        randomDelay = mkOption {
          type = types.int;
          default = 0;
          description = lib.mdDoc "Random delay in seconds to add to the systemd timer.";
        };
      };
    };
in {
  options.services.kopia.instances = with lib; mkOption {
    default = { };
    type = types.attrsOf (types.submodule kopiaOpts);
  };

  config = let
    mkInstanceServiceConfig = instance: {
      description = "Kopia automated backup";
      serviceConfig = {
        Type = "oneshot";
        User = instance.user;
        Group = instance.group;
        ExecStart = "${instance.package}/bin/kopia --config-file=${instance.configFile} snapshot create";
        StateDirectory = "kopia-${instance.name}";
        StateDirectoryMode = "0700";
      };
    };
    mkInstanceTimer = instance: {
      wantedBy = [ "timers.target" ];
      partOf = [ "kopia-${instance.name}.service" ];
      timerConfig = {
        Unit = "kopia-${instance.name}.service";
        OnCalendar = [ "${instance.schedule}" ];
      } // lib.mkIf (instance.randomDelay > 0) {
        RandomizedDelaySec = "${instance.randomDelay}";
      };
    };
    mkInstanceUsersConfig = instance: {
      groups."kopia-${instance.name}" = lib.mkIf (instance.group == "kopia-${instance.name}") {
        name = "kopia-${instance.name}";
      };
      users."kopia-${instance.name}" = lib.mkIf (instance.user == "kopia-${instance.name}") {
        name = "kopia-${instance.name}";
        isSystemUser = true;
        group = instance.group;
      };
    };
    instances = lib.attrValues cfg.instances;
  in {
    systemd.services = lib.mkMerge (
      map (
        instance:
        lib.mkIf instance.enable {
          "authelia-${instance.name}" = mkInstanceServiceConfig instance;
        }
      ) instances
    );
    systemd.timers = lib.mkMerge (
      map (
        instance:
        lib.mkIf instance.enable {
          "authelia-${instance.name}" = mkInstanceTimer instance;
        }
      ) instances
    );
    users = lib.mkMerge (
      map (instance: lib.mkIf instance.enable (mkInstanceUsersConfig instance)) instances
    );
  };

  # -- old single-instance code --

  system.activationScripts.kopia-activation-script = {
    deps = [ "etc" ];
    text = ''
${pkgs.kopia}/bin/kopia --config-file=${TBD} repository disconnect
KOPIA_CONFIG_TOKEN=$(cat ${cfg.configTokenFile})
${pkgs.kopia}/bin/kopia --config-file=${TBD} repository connect from-config --token "$KOPIA_CONFIG_TOKEN"
  '';
  };

  systemd.tmpfiles.rules = [
    "L+ ${cfg.stateDir}/repository.config - - - - ${cfg.repositoryConfig}"
  ];

  security.wrappers = mkIf cfg.securityWrapper {
    kopia = {
      source = "${pkgs.kopia}/bin/kopia";
      owner = cfg.user;
      group = "users";
      permissions = "u=rwx,g=,o=";
      capabilities = "cap_dac_read_search=+ep";
    };
  };
}
```
snapshot-wrapper.sh
```sh
#!/bin/sh

set -Eeuxo pipefail

filesystem=$(stat -f -c %T "$1")

case "$filesystem" in
    bcachefs) ;;
    btrfs) ;;
    zfs) ;;
    *) exec kopia snapshot create "$@" ;;
esac

targetpath="$1"
snapshotpath="$1/@nixos-kopia-backup-snapshot"

shift

case "$filesystem" in
    bcachefs)
        snapshotpath="$targetpath"
        echo "Unimplemented support for bcachefs snapshots!"
        ;;
    btrfs)
        if btrfs subvolume delete "$snapshotpath"; then
            echo "Deleted old snapshot, previous backup may have been interrupted."
        fi
        btrfs subvolume snapshot -r "$1" "$snapshotpath"
        ;;
    zfs)
        snapshotpath="$targetpath"
        echo "Unimplemented support for zfs snapshots!"
        ;;
    *)
        echo "Warning: snapshot support for $filesystem is incomplete (incorrectly implemented)"
        ;;
esac

kopia snapshot create "$snapshotpath" --override-source "$targetpath" "$@"

case "$filesystem" in
    bcachefs)
        ;;
    btrfs)
        btrfs subvolume delete "$snapshotpath"
        ;;
    zfs)
        ;;
    *)
        echo "Warning: snapshot support for $filesystem is incomplete (incorrectly implemented)"
        ;;
esac
```
