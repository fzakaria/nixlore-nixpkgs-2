From: "p3lim" <p3lim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kresd: add RFC 42 style .settings [experimental]
Date: Sun, 05 Oct 2025 13:12:28 +0000
Message-ID: <154610.c3369050141@nixpkgs.nixlore.dev>
In-Reply-To: <154610@nixpkgs.nixlore.dev>
References: <154610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154610#issuecomment-3369050141
X-GitHub-Login: p3lim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled upon this issue after setting up a module for myself for knot-resolver 6.x, and I agree that it should be a separate module (and package) considering the quite significant shift in how it's supposed to be configured and run, deprecating the current module (and eventually taking its name).

Attached is an example of the new module (not gonna raise a new PR for this because I don't have any attachment to the module or the package), following newer standards for options and services (mostly, missing defaults and such), depending on a new package named "knot-resolver6" which includes the management utility "kresctl".
```nix
{config, lib, pkgs, ...}:
let
  cfg = config.services.kresd6;
  configRaw = pkgs.writeTextFile {
    name = "config.json";
    text = builtins.toJSON cfg.settings;
  };
  configValidated = pkgs.runCommandLocal "config.json" {} ''
    '${pkgs.jq}/bin/jq' < '${configRaw}' > "$out"
    '${pkgs.knot-resolver6}/bin/kresctl' validate "$out"
  '';
in {
  options.services.knot-resolver = {
    enable = lib.mkEnableOption;
    package = lib.mkPackageOption pkgs "knot-resolver6" {};
    settings = lib.mkOption {
      type = (pkgs.formats.json {}).type;
      default = {}; # TBD
      example = {}; # TODO
      description = ''
        Configuration for knot-resolver, as a Nix attribute set.

        For configuration reference (described as YAML) see
        <https://www.knot-resolver.cz/documentation/latest/config-overview.html>
      '';
    };
  };

  config = lib.mkIf cfg.enable {
    environment.etc."knot-resolver6/config.json".source = configValidated; # optional

    systemd.services.knot-resolver = {
      description = "";
      wants = [ "network-online.target" ];
      after = [ "network-online.target" ];
      wantedBy = [ "multi-user.target" ];
      serviceConfig = {
        ExecStart = "${pkgs.knot-resolver6}/bin/knot-resolver --config=${configValidated}";
        ExecReload = "${pkgs.knot-resolver6}/bin/kresctl reload --config=${configValidated}";
        Type = "notify";
        TimeoutStartSec = "10s";
        KillSignal = "SIGINT";
        Restart = "always";
        Environment = {
          KRES_LOGGING_TARGET = "syslog";
        };

        DynamicUser = true;
        AmbientCapabilities = "CAP_NET_BIND_SERVICE CAP_SETPCAP";
        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE CAP_SETPCAP";
        MemoryDenyWriteExecute = true;
        ProtectControlGroups = true;
        ProtectHome = "tmpfs";
        ProtectKernelModules = true;
        ProtectKernelTunables = true;
        RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6 AF_NETLINK";
        RestrictNamespaces = true;
        RestrictRealtime = true;
        SystemCallArchitectures = "native";
        SystemCallFilter = [ "@system-service" ];

        RuntimeDirectory = "knot-resolver6";
        RuntimeDirectoryMode = "0770";
        StateDirectory = "knot-resolver6";
        StateDirectoryMode = "0770";
        CacheDirectory = "knot-resolver6";
        CacheDirectoryType = "0770";
      };
      stopIfChanged = false;
    };
  };
}
```
