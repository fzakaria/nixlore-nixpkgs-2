From: "tecosaur" <tecosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request - Kopia
Date: Sun, 02 Feb 2025 17:17:11 +0000
Message-ID: <163024.c2629477980@nixpkgs.nixlore.dev>
In-Reply-To: <163024@nixpkgs.nixlore.dev>
References: <163024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163024#issuecomment-2629477980
X-GitHub-Login: tecosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have made some more progress (I'll probably have to put this down now for a bit, if anybody else wants to carry this on a little further that would be great).

kopia.nix
```nix
{ config, lib, options, pkgs, ... }:

with lib;

let
  cfg = config.services.kopia;
  formatJson = pkgs.formats.json {  };
  # mkIgnoreFile = excludes:
  #   pkg.writeText ".kopiaignore" (concatMapStrings (s: s + "\n") excludes);
  # mkIgnoreSymlink = dir: excludes:
  #   "L+ ${dir}/.kopiaignore - - - - ${mkIgnoreFile excludes}";
  mkPolicyFile = policy: formatJson.generate "kopia-policy.json" policy;
  mkSecretOpt = isrequired: name: let
    strorfile = types.either types.str (types.submodule {
      options = {
        file = mkOption {
          type = types.path;
          description = "Path to a file containing the ${name}.";
        };
      };
    })
    in mkOption {
      type = if isrequired then strorfile else types.nullOr strorfile;
      description = "The ${name}, or a path containing it."
    };
  shellWrapSecret = secret: flag: env: cmd:
    if secret == null then cmd
    else if isString secret then
      "${cmd} ${flag}=${secret}"
    else
      "${env}=$(cat ${secret.file}) ${cmd}";
  shellAddFlag = flag: value: cmd:
    if value == null then cmd
    else "${cmd} ${flag}=${value}";
  shellAddFlags = flags: cmd:
    let flagargs = builtins.mapAttrs (name: value: " --${name}=${value}") flags;
    in cmd + (concatStrings flagargs);
  mkRepositoryType = name: args: types.submodule {
    options = {
      "${name}" = {
        password = mkSecretOpt true "Kopia repository password";
        flags = mkOption {
          type = types.attrsOf types.str;
          default = { };
          description = "Flags to pass to the repository command.";
        };
      } // args;
    };
  };
  kopiaPolicyType = attrs: types.submodule {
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
        action = types.either (types.submodule {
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

        package = mkPackageOption pkgs "kopia" { };

        user = mkOption {
          type = types.str;
          default = "kopia-${name}";
          description = mdDoc "User account under which backups are performed.";
        };

        group = mkOption {
          type = types.str;
          default = "kopia-${name}";
          description = mdDoc "Primary group for the user.";
        };

        useSnapshot = mkOption {
          type = types.bool;
          default = true;
          description = mdDoc "Use snapshot for backups.";
        };

        securityWrapper = mkOption {
          type = types.bool;
          default = true;
          description = mdDoc "Enable security wrapper for Kopia binary.";
        };

        globalPolicy = kopiaPolicyType {
          default = { };
          description = mdDoc "Global policy settings for Kopia.";
        };

        repository = mkOption {
          type = types.oneOf [
            (mkRepositoryType "server" {
              url = mkOption {
                type = types.str;
                description = "The URL of the Kopia server.";
              };
            })
            (mkRepositoryType "from-config" {
              password = mkSecretOpt false "Kopia repository password";
              token = mkOption {
                type = types.nullOr types.str;
                description = mdDoc "The Kopia token to use for backups, generated by `kopia repository status -t`.";
              };
              token-file = mkOption {
                type = types.nullOr types.path;
                description = "Path to a file containing the Kopia token, generated by `kopia repository status -t`.";
              };
            })
            (mkRepositoryType "azure" {
              container = mkOption {
                type = types.str;
                description = "The container to use for backups.";
              };
              storage-account = mkSecretOpt true "Azure storage account";
              storage-key = mkSecretOpt false "Azure storage key";
              storage-domain = mkSecretOpt false "Azure storage domain";
              sas-token = mkSecretOpt false "Azure SAS token";
              tenant-id = mkSecretOpt false "Azure tenant ID";
              client-id = mkSecretOpt false "Azure client ID";
              client-secret = mkSecretOpt false "Azure client secret";
            })
            (mkRepositoryType "b2" {
              bucket = mkOption {
                type = types.str;
                description = "The B2 bucket to use for backups.";
              };
              key-id = mkSecretOpt true "B2 key ID";
              key = mkSecretOpt true "B2 key";
            })
            (mkRepositoryType "filesystem" {
              path = mkOption {
                type = types.path;
                description = "The path to the filesystem repository.";
              };
            })
            (mkRepositoryType "gcs" {
              bucket = mkOption {
                type = types.str;
                description = "The GCS bucket to use for backups.";
              };
            })
            (mkRepositoryType "gdrive" {
              folder-id = mkOption {
                type = types.str;
                description = "The Google Drive folder to use for backups.";
              };
            })
            (mkRepositoryType "rclone" {
              remote-path = mkOption {
                type = types.str;
                description = "The remote path to use for backups.";
              };
            })
            (mkRepositoryType "s3" {
              bucket = mkOption {
                type = types.str;
                description = "The S3 bucket to use for backups.";
              };
              access-key = mkSecretOpt true "S3 access key";
              secret-access-key = mkSecretOpt true "S3 secret access key";
              session-token = mkSecretOpt false "S3 session token";
            })
            (mkRepositoryType "sftp" {
              path = mkOption {
                type = types.str;
                description = "The path to the SFTP server.";
              };
              host = mkOption {
                type = types.str;
                description = "The host of the SFTP server.";
              };
              username = mkOption {
                type = types.str;
                description = "The user to use for the SFTP server.";
              };
            })
            (mkRepositoryType "webdav" {
              url = mkOption {
                type = types.str;
                description = "The URL of the WebDAV server.";
              };
              webdav-username = mkSecretOpt false "WebDAV username";
              webdav-password = mkSecretOpt false "WebDAV password";
            })
          ];
          description = "The repository to use for backups.";
        };

        schedule = mkOption {
          type = types.str;
          default = "daily";
          description = mdDoc "Systemd OnCalendar schedule to run Kopia backups at.";
        };

        randomDelay = mkOption {
          type = types.int;
          default = 0;
          description = mdDoc "Random delay in seconds to add to the systemd timer.";
        };

        autoRestore = {
          enabled = mkOption {
            type = types.bool;
            default = false;
            description = mdDoc "Enable automatic restore of backups.";
          };
          sentinelFile = mkOption {
            type = types.nullOr types.string;
            default = ".kopia-backed";
            description = "Path to the sentinel file to use for automatic restore.";
          };
        };
      };
    };
in {
  options.services.kopia.instances = with lib; mkOption {
    type = types.attrsOf (types.submodule kopiaOpts);
    default = { };
    example = {
      main = {
        enable = true;
        repository.b2 = {
          bucket = "my-kopia-backup";
          key.file = "/etc/kopia/b2-key";
          key-id.file = "/etc/kopia/b2-key-id";
        };
        globalPolicy = {
          retention.keepLatest = 5;
          compression.neverCompress = [ ".gz" ".zip" ];
        };
        paths = [ "/var/lib" ];
        schedule = "hourly";
        autoRestore.enabled = true;
      };
    };
  };

  config = let
    mkBackupScript = instance: let
      kopiacmd = if instance.securityWrapper
                 then "/run/wrappers/bin/kopia-${instance.name}"
                 else "${instance.package}/bin/kopia";
      pathCmds = concatMapStrings (path: "${./create-snapshot.sh} ${kopiacmd} ${path}\n") instance.paths;
      passwordenv = if instance.passwordFile != null
                    then "export KOPIA_PASSWORD_FILE=${instance.passwordFile}\n"
                    else if instance.password != null
                    then "export KOPIA_PASSWORD=${instance.password}\n"
                    else "";
      snapshotenv = if instance.useSnapshot
                    then "export NIX_KOPIA_SNAPSHOT=1\n"
                    else "";
      sentinelenv = if (instance.autoRestore.enabled && instance.autoRestore.sentinelFile != null)
                    then "export NIX_KOPIA_SENTINEL_CMD=/run/wrappers/bin/kopia-${instance.name}-create-sentinel\n"
                    else "";
    in pkgs.writeShellScript "kopia-${instance.name}-backup.sh" (
      snapshotenv + sentinelenv + passwordenv + pathCmds);
    mkRepositoryArgs = instance: let
      repotype = builtins.head (builtins.attrNames instance.repository);
      repoconf = instance.repository.${repotype};
      genericBuilders = conf: [
        (shellWrapSecret conf.password "--password" "KOPIA_PASSWORD")
        (shellAddFlags conf.flags)
      ];
      serverBuilders = conf: [
        (shellAddFlag "--url" conf.url)
      ];
      fromConfigBuilders = conf: [
        (shellAddFlag "--container" conf.container)
        (shellAddFlag "--token" conf.token)
        (shellAddFlag "--token-file" conf.token-file)
      ];
      azureBuilders = conf: [
        (shellAddFlag "--container" conf.container)
        (shellWrapSecret conf.storage-account "--storage-account" "AZURE_STORAGE_ACCOUNT")
        (shellWrapSecret conf.storage-key "--storage-key" "AZURE_STORAGE_KEY")
        (shellWrapSecret conf.storage-domain "--storage-domain" "AZURE_STORAGE_DOMAIN")
        (shellWrapSecret conf.sas-token "--sas-token" "AZURE_STORAGE_SAS_TOKEN")
        (shellWrapSecret conf.tenant-id "--tenant-id" "AZURE_TENANT_ID")
        (shellWrapSecret conf.client-id "--client-id" "AZURE_CLIENT_ID")
        (shellWrapSecret conf.client-secret "--client-secret" "AZURE_CLIENT_SECRET")
      ];
      b2Builders = conf: [
        (shellAddFlag "--bucket" conf.bucket)
        (shellWrapSecret conf.key-id "--key-id" "B2_KEY_ID")
        (shellWrapSecret conf.key "--key" "B2_KEY")
      ];
      filesystemBuilders = conf: [
        (shellAddFlag "--path" conf.path)
      ];
      gcsBuilders = conf: [
        (shellAddFlag "--bucket" conf.bucket)
      ];
      gdriveBuilders = conf: [
        (shellAddFlag "--folder-id" conf.folder-id)
      ];
      rcloneBuilders = conf: [
        (shellAddFlag "--remote-path" conf.remote-path)
      ];
      s3Builders = conf: [
        (shellAddFlag "--bucket" conf.bucket)
        (shellWrapSecret conf.access-key "--access-key" "AWS_ACCESS_KEY_ID")
        (shellWrapSecret conf.secret-access-key "--secret-access-key" "AWS_SECRET_ACCESS_KEY")
        (shellWrapSecret conf.session-token "--session-token" "AWS_SESSION_TOKEN")
      ];
      sftpBuilders = conf: [
        (shellAddFlag "--path" conf.path)
        (shellAddFlag "--host" conf.host)
        (shellAddFlag "--username" conf.username)
      ];
      webdavBuilders = conf: [
        (shellAddFlag "--url" conf.url)
        (shellWrapSecret conf.webdav-username "--webdav-username" "KOPIA_WEBDAV_USERNAME")
        (shellWrapSecret conf.webdav-password "--webdav-password" "KOPIA_WEBDAV_PASSWORD")
      ];
      builderDispatch = {
        server = serverBuilders;
        from-config = fromConfigBuilders;
        azure = azureBuilders;
        b2 = b2Builders;
        filesystem = filesystemBuilders;
        gcs = gcsBuilders;
        gdrive = gdriveBuilders;
        rclone = rcloneBuilders;
        s3 = s3Builders;
        sftp = sftpBuilders;
        webdav = webdavBuilders;
      };
      specificBuilder = builderDispatch.${repotype};
      genericCmd = builtins.foldl' (acc: builder: builder acc) "" genericBuilders;
      specificCmd = builtins.foldl' (acc: builder: builder acc) genericCmd specificBuilder repoconf;
    in specificCmd;
    mkInstanceServiceConfig = instance: {
      description = "Kopia automated backup";
      serviceConfig = {
        Type = "oneshot";
        User = instance.user;
        Group = instance.group;
        ExecStart = mkBackupScript instance;
        StateDirectory = "kopia/${instance.name}";
        StateDirectoryMode = "0700";
      };
    };
    mkInstanceRepositoryScript = instance: {
      description = "Kopia repository setup";
      before = [ "kopia-${instance.name}.service" ];
      requiredBy = [ "kopia-${instance.name}.service" ];
      script = ''
      if ! ${instance.package}/bin/kopia repository connect ${mkRepositoryArgs instance}
        ${instance.package}/bin/kopia repository create ${mkRepositoryArgs instance}
      fi
      '';
      serviceConfig = {
        Type = "oneshot";
        User = instance.user;
        Group = instance.group;
        RemainAfterExit = true;
        StateDirectory = "kopia/${instance.name}";
        StateDirectoryMode = "0700";
      };
    };
    mkInstancePolicyService = instance: {
      description = "Kopia policy setup";
      before = [ "kopia-${instance.name}.service" ];
      requiredBy = [ "kopia-${instance.name}.service" ];
      script = ''
      ${instance.package}/bin/kopia policy import --delete-other-policies --from-file=${mkPolicyFile instance.globalPolicy}
      '';
      serviceConfig = {
        Type = "oneshot";
        User = instance.user;
        Group = instance.group;
        RemainAfterExit = true;
        StateDirectory = "kopia/${instance.name}";
        StateDirectoryMode = "0700";
      };
    };
    mkRestoreScript = instance: let
      passwordenv = if instance.passwordFile != null
                    then "export KOPIA_PASSWORD_FILE=${instance.passwordFile}\n"
                    else if instance.password != null
                    then "export KOPIA_PASSWORD=${instance.password}\n"
                    else "";
      getSnapshotId = ''
      SNAPSHOT_ID=$(kopia snapshot list -n 1 --json)
      SNAPSHOT_ID=''${SNAPSHOT_ID#*'"id":"'}
      SNAPSHOT_ID=''${SNAPSHOT_ID%%\"*}
      if [ -z "$SNAPSHOT_ID" ]; then
        echo "No snapshots found"
        exit 1
      fi
      if [ ! ''${#SNAPSHOT_ID} -eq 32 ]; then
        echo "Invalid snapshot ID: '$SNAPSHOT_ID'"
        exit 1
      fi
      '';
      restoreCond = if instance.autoRestore.sentinelFile != null
                    then path: "[ ! -e ${path}/${instance.autoRestore.sentinelFile} ]"
                    else path: "[ ! -e ${path} ]";
      pathCmds = concatMapStrings (path: ''
      if ${restoreCond path}; then
        echo "Restoring ${path}"
        ${instance.package}/bin/kopia restore $SHAPSHOT_ID/${path} ${path}
      fi
      '') instance.paths;
      in pkgs.writeShellScript "kopia-${instance.name}-restore.sh" (
        passwordenv + getSnapshotId + pathCmds);
    mkInstanceRestoreService = instance:  {
      description = "Kopia restore setup";
      before = [ "kopia-${instance.name}.service" ];
      requiredBy = [ "kopia-${instance.name}.service" ];
      serviceConfig = {
        Type = "oneshot";
        User = instance.user;
        Group = instance.group;
        ExecStart = "/run/wrappers/bin/kopia-${instance.name}-restore";
        RemainAfterExit = true;
        StateDirectory = "kopia/${instance.name}";
        StateDirectoryMode = "0700";
      };
    };
    mkSentinelScript = instance: if instance.autoRestore.sentinelFile != null
      then pkgs.writeShellScript "kopia-${instance.name}-create-sentinel.sh" ''
      touch "$1/${instance.autoRestore.sentinelFile}"
      chmod 000 "$1/${instance.autoRestore.sentinelFile}"
      '';
    else "echo 'No sentinel file specified'";
    mkInstanceWrapper = instance: {
      "kopia-${instance.name}" = {
        source = "${pkgs.kopia}/bin/kopia";
        owner = instance.user;
        group = "users";
        permissions = "u=rwx,g=,o=";
        capabilities = "cap_dac_read_search=+ep";
      };
    } // if instances.autoRestore.enabled then
      {
        "kopia-${instance.name}-restore" = {
          source = mkRestoreScript instance;
          owner = instance.user;
          group = "users";
          permissions = "u=rwx,g=,o=";
          capabilities = ''
          cap_dac_override=+ep
          cap_chown=+ep
          cap_fowner=+ep
          cap_setuid=+ep
          cap_setgid=+ep
          '';
        };
      } // if instances.autoRestore.sentinelFile != null then
      {
        "kopia-${instance.name}-create-sentinel" = {
          source = mkSentinelScript instance;
          owner = instance.user;
          group = "users";
          permissions = "u=rw,g=,o=";
          capabilities = "cap_dac_override=+ep";
        };
      } else { };
      else { };
    mkInstanceServices = instance: {
      "kopia-${instance.name}" = mkInstanceServiceConfig instance;
      "kopia-${instance.name}-repository" = mkInstanceRepositoryScript instance;
    } // if instance.autoRestore.enabled then
      {
        "kopia-${instance.name}-restore" = mkInstanceRestoreService instance;
      } else { };
    mkInstanceTimer = instance: {
      wantedBy = [ "timers.target" ];
      partOf = [ "kopia-${instance.name}.service" ];
      timerConfig = {
        Unit = "kopia-${instance.name}.service";
        OnCalendar = [ "${instance.schedule}" ];
      } // mkIf (instance.randomDelay > 0) {
        RandomizedDelaySec = "${instance.randomDelay}";
      };
    };
    mkInstanceUsersConfig = instance: {
      groups."kopia-${instance.name}" = mkIf (instance.group == "kopia-${instance.name}") {
        name = "kopia-${instance.name}";
      };
      users."kopia-${instance.name}" = mkIf (instance.user == "kopia-${instance.name}") {
        name = "kopia-${instance.name}";
        isSystemUser = true;
        group = instance.group;
      };
    };
    instances = attrValues cfg.instances;
  in {
    systemd.services = mkMerge (
      map (
        instance:
        mkIf instance.enable (mkInstanceServices instance)
      ) instances
    );
    systemd.timers = mkMerge (
      map (
        instance:
        mkIf instance.enable {
          "kopia-${instance.name}" = mkInstanceTimer instance;
        }
      ) instances
    );
    security.wrappers = mkMerge (
      map (
        instance:
        mkIf (instance.enable && instance.securityWrapper)
          (mkInstanceWrapper instance)
      ) instances
    )
    users = mkMerge (
      map (instance: mkIf instance.enable (mkInstanceUsersConfig instance)) instances
    );
  };
}
```
create-snapshot.sh
```nix
#!/bin/sh

# Usage: create-snapshot.sh <kopia> <path> <args>...
#
# Create a snapshot of <path> using the Kopia executable <kopia> and
# passing through <args>.
#
# This loads the contents of the file indicated by KOPIA_PASSWORD_FILE, if set,
# into the envvar KOPIA_PASSWORD.
#
# When NIX_KOPIA_SNAPSHOT is set, on compatible filesystems a snapshot of
# <path> is created for the duration of the backup.
#
# When NIX_KOPIA_SENTINEL_CMD is set, a sentinel file will be created
# by calling it with the target path as the argument prior to the backup.

set -Eeuxo pipefail

kopiaexec="$1"
shift

targetpath="$1"
shift

if [ -n "$KOPIA_PASSWORD_FILE" ]; then
    export KOPIA_PASSWORD="$(cat "$KOPIA_PASSWORD_FILE")"
fi

if [ -n "$NIX_KOPIA_SENTINEL_CMD" ]; then
    "$NIX_KOPIA_SENTINEL_CMD" "$targetpath"
fi

if [ -z "$NIX_KOPIA_SNAPSHOT" ]; then
    exec "$kopiaexec" snapshot create "$@" -- "$targetpath"
fi

filesystem=$(stat -f -c %T "$targetpath")

case "$filesystem" in
    bcachefs) ;;
    btrfs) ;;
    zfs) ;;
    *) exec "$kopiaexec" snapshot create "$@" -- "$targetpath" ;;
esac

snapshotpath="$targetpath/@nixos-kopia-backup-snapshot"

case "$filesystem" in
    bcachefs)
        snapshotpath="$targetpath"
        echo "Unimplemented support for bcachefs snapshots!"
        ;;
    btrfs)
        if [ -e "$snapshotpath" ] && btrfs subvolume delete "$snapshotpath"; then
            echo "Deleted old snapshot, previous backup may have been interrupted."
        fi
        btrfs subvolume snapshot -r "$targetpath" "$snapshotpath"
        ;;
    zfs)
        snapshotpath="$targetpath"
        echo "Unimplemented support for zfs snapshots!"
        ;;
    *)
        echo "Warning: snapshot support for $filesystem is incomplete (incorrectly implemented)"
        ;;
esac

"$kopiaexec" snapshot create --override-source "$targetpath" "$@" -- "$snapshotpath"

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
