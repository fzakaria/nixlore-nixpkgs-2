From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: cloud connection issues
Date: Sun, 12 Jun 2022 11:17:00 +0000
Message-ID: <127375.c1153132356@nixpkgs.nixlore.dev>
In-Reply-To: <127375@nixpkgs.nixlore.dev>
References: <127375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127375#issuecomment-1153132356
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made this module I'm calling our-netdata.nix and just adding to `imports`:

```nix
# Module to prototype what should go in the official module
{ config, pkgs, lib, ... }:
let
  cfg = config.services.our-netdata;
  goConf = metrics: pkgs.runCommand "goConf" { }
    ''
      mkdir -p $out
      cp ${pkgs.netdata}/lib/netdata/conf.d/go.d.conf $out
      cp ${pkgs.netdata}/lib/netdata/conf.d/go.d/* $out
      chmod +w $out/*
      ${pkgs.yq-go}/bin/yq -Pi e '.jobs += ${builtins.toJSON metrics}' $out/prometheus.conf
    '';

in

{
  options.services.our-netdata = {
    prometheusMetrics = lib.mkOption {
      type = with lib.types; listOf attrs;
      default = [ ];
    };
    register = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Whether to register the node with Netdata Cloud";
    };
    token = lib.mkOption {
      type = lib.types.str;
      default = "";
      description = "Claim token, copy this from the --claim-token= argument in the Netdata UI";
    };
    rooms = lib.mkOption {
      type = lib.types.str;
      default = "";
      description = "Claim room IDs, copy this from the --claim-rooms= argument in the Netdata UI";
    };
    url = lib.mkOption { type = lib.types.str; default = "https://app.netdata.cloud"; };
  };
  config = {
    services.netdata.enableAnalyticsReporting = true;
    services.netdata.config = {
      global = {
        "debug log" = "/dev/null";
        "access log" = "syslog";
        "error log" = "syslog";
        # Limit memory usage
        "memory mode" = "dbengine";
        "page cache size" = 16;
        "dbengine multihost disk space" = 512;
      };
      "plugin:go.d" = lib.mkIf (cfg.prometheusMetrics != [ ]) {
        # To configure go.d we must create an entire config directory
        "command options" = "-c ${goConf cfg.prometheusMetrics}";
      };
    };

    # It's ok to keep running during system activation    
    systemd.services.netdata.stopIfChanged = false;
    systemd.services.netdata.serviceConfig.ExecPostStart = ''
      while [ "$(netdatacli ping)" != pong ]; do sleep 0.5; done
    '';

    systemd.services.registerNetdata =
      assert !cfg.register || (cfg.token != "" && cfg.rooms != "");
      lib.mkIf cfg.register {
        description = "Netdata Cloud Registration";
        requires = [ "netdata.service" ];
        after = [ "netdata.service" ];
        wantedBy = [ "multi-user.target" ];
        path = with pkgs; [ curl openssl gawk netdata ];
        serviceConfig = {
          Type = "oneshot";
          TimeoutSec = 60;
        };
        script = ''
          if [ "$(netdatacli ping)" != pong ]; then
            sleep 10
            if [ "$(netdatacli ping)" != pong ]; then
              echo netdata not running >&2
              exit 200
            fi
          fi
          if ! netdata-claim.sh -url=${cfg.url} -token=${cfg.token} -rooms=${cfg.rooms}; then
            code=$?
            # handle already-registered response
            if [ $code -ne 13 ]; then
              exit $code
            fi
            exit 0
          fi
        '';
      };
  };
}
```
