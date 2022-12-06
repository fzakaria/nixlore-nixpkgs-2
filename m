From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swraid/mdcheck: add mdcheck timer for swraid device scrub
Date: Tue, 06 Dec 2022 01:18:48 +0000
Message-ID: <204713.c1338524059@nixpkgs.nixlore.dev>
In-Reply-To: <204713@nixpkgs.nixlore.dev>
References: <204713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204713#issuecomment-1338524059
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel free to use anything from here:
```nix
{ config, lib, pkgs, ... }:

let
  cfg = config.toupstream.hardware.raid;

  inherit (lib) mkEnableOption mkIf mkMerge mkOption optional optionalAttrs types;
  inherit (import ../../../common/lib.nix { inherit config lib pkgs; }) mkBoolOption;

  diskPath = e:
    "/dev/disk/by-${e.idBy}/${e.name}";

  mdadmConf = ''
    MAILADDR = ${cfg.monitor.recipient}
    MAILFROM = no-reply@${config.networking.hostName}

  ''
  + "DEVICE " + lib.concatMapStringsSep " "
    (e: ''${diskPath e}${cfg.partitionSuffix}'')
    cfg.drives
  + "\n\n"
  + lib.concatMapStringsSep "\n"
    (e: "ARRAY /dev/${e.device} " + lib.concatStringsSep " " (lib.mapAttrsToList (k: v: "${k}=${v}") {
      metadata = e.version;
      UUID = e.uuid;
      name = config.networking.hostName + ":" + e.name;
    }))
    cfg.arrays;

  commonServiceConfig = {
    PrivateTmp = true;
    ProtectSystem = "strict";
    ProtectHome = "tmpfs";
  };

  enable = builtins.length cfg.drives > 0;
  doMonitor = builtins.length cfg.arrays > 0;

  arrayPath = array:
    "/sys/block/${array.device}/md";

in
{
  meta.maintainers = with lib.maintainers; [ peterhoeg ];

  options.toupstream.hardware.raid = {
    partitionSuffix = mkOption {
      description = "Partition suffix";
      type = types.str;
      default = "-part1";
    };

    earlyInit = mkOption {
      description = "Set up the RAID in initrd to ensure that the RAID is assembled with the proper name";
      type = types.bool;
      default = true;
    };

    openFirewall = mkBoolOption "Open the firewall for services that can be read remotely." true;

    temperature = {
      enable = mkBoolOption "Drive temperatures" true;

      preferHddtemp = mkBoolOption "Prefer hddtemp instead of drivetemp" false;
    };

    optimize = {
      enable = mkEnableOption "optimize software RAID";

      stripeCache = mkOption {
        description = "Device stripe cache size";
        type = types.ints.positive;
        default = 4096;
      };

      readAhead = mkOption {
        description = "Device read-ahead";
        type = types.ints.positive;
        default = 65535;
      };

      speed = mkOption {
        description = "Maximum resync/rebuild speed";
        type = types.ints.positive;
        default = 500000;
      };
    };

    drives = mkOption {
      description = "List of drives for software RAID";
      default = [ ];
      type = types.listOf
        (types.submodule {
          options = {
            name = mkOption {
              description = "Drive name without the full path.";
              type = types.str;
            };

            idBy = mkOption {
              description = "The method to identify the drive.";
              type = types.enum [ "path" "wwn" ];
              default = "path";
            };
          };
        });
    };

    monitor = {
      recipient = mkOption {
        description = "Notification recipient";
        type = types.str;
      };
    };

    scrub = {
      enable = mkEnableOption "automatic scrubbing";

      startAt = mkOption {
        description = "When to scrub";
        type = types.str;
        default = "weekly";
      };
    };

    arrays = mkOption {
      description = "software RAID arrays";
      default = [ ];
      type = types.listOf
        (types.submodule {
          options = {
            device = mkOption {
              description = "Device";
              type = types.str;
            };

            uuid = mkOption {
              description = "Device UUID";
              type = types.str;
            };

            name = mkOption {
              description = "Device name";
              type = types.str;
            };

            version = mkOption {
              description = "Version";
              type = types.enum [ "0.9" "1.2" ];
              default = "1.2";
            };
          };
        });
    };
  };

  config = mkMerge [
    (mkIf enable {
      hardware = {
        sata.timeout = {
          deciSeconds = 70;
          drives = map (e: { name = e.name; idBy = "path"; }) cfg.drives;
        };
      };

      systemd.services.mdmonitor.enable = false;
    })

    (mkIf doMonitor {
      boot.initrd.mdadmConf = mkIf cfg.earlyInit mdadmConf;
      environment.etc."mdadm/mdadm.conf".text = mdadmConf;
      systemd.services.mdadm = {
        description = "Monitor RAID";
        wantedBy = [ "multi-user.target" ];
        serviceConfig = commonServiceConfig // {
          Type = "exec";
          ExecStart = "${pkgs.mdadm}/bin/mdadm --monitor --scan";
        };
      };
    })

    (mkIf cfg.optimize.enable {
      boot.kernel.sysctl = {
        "dev.raid.speed_limit_max" = cfg.optimize.speed;
      };

      systemd.services = lib.listToAttrs (map
        (e: lib.nameValuePair
          "optimize-${e.device}"
          {
            description = "Optimize software RAID speed";
            wantedBy = [ "multi-user.target" ];
            unitConfig.ConditionPathExists = [
              "/dev/${e.device}"
              (arrayPath e)
            ];
            script = ''

              ###
              # /dev/${e.device}
              ###

              # read-ahead
              ${lib.getBin pkgs.util-linux}/bin/blockdev \
                --setra ${toString cfg.optimize.readAhead} \
                /dev/${e.device}

              # stripe cache size
              echo ${toString cfg.optimize.stripeCache} > \
                ${arrayPath e}/stripe_cache_size

              # use all resources for recovery
              echo max > \
                ${arrayPath e}/sync_max
            '';
            serviceConfig = commonServiceConfig // {
              Type = "oneshot";
              PrivateNetwork = true;
            };
          })
        cfg.arrays);
    })

    (mkIf cfg.scrub.enable {
      systemd.services = lib.listToAttrs (map
        (e: lib.nameValuePair
          "scrub-${e.device}"
          {
            description = "Scrub ${e.device}";
            inherit (cfg.scrub) startAt;
            unitConfig.ConditionPathExists = [
              "/dev/${e.device}"
              (arrayPath e)
            ];
            serviceConfig = commonServiceConfig // {
              Type = "oneshot";
              ExecStart = "${pkgs.runtimeShell} -c 'echo scrub > ${arrayPath e}/sync_action'";
              PrivateNetwork = true;
            };
          })
        cfg.arrays);
    })

    (mkIf cfg.temperature.enable {
      boot.kernelModules = optional (!cfg.temperature.preferHddtemp) "drivetemp";

      hardware.sensor.hddtemp = {
        enable = cfg.temperature.preferHddtemp;
        drives = map diskPath cfg.drives;
      };

      networking.firewall.allowedTCPPorts = [
      ]
      ++ optional (cfg.openFirewall && cfg.temperature.preferHddtemp) 7634;
    })
  ];
}
```
