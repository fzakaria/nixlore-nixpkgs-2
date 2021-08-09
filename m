From: "lxea" <lxea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create maddy nixos module
Date: Mon, 09 Aug 2021 13:43:39 +0000
Message-ID: <133256.c895234539@nixpkgs.nixlore.dev>
In-Reply-To: <133256@nixpkgs.nixlore.dev>
References: <133256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133256#issuecomment-895234539
X-GitHub-Login: lxea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I dont have any sort of way to properly test this within the actual nixos repo but I've got a personal working module/service you can try

```
{ config, pkgs, lib, ... }:
let
  cfg = config.services.maddy;
in
with lib;

{
  options = {
    services.maddy = {
      enable = mkEnableOption "Maddy, A free an open source mail server";

      user = mkOption {
        default = "maddy";
        type = with types; uniq string;
        description = ''
          Name of the user under which maddy will run.
        '';
      };
      group = mkOption {
        default = "maddy";
        type = with types; uniq string;
        description = ''
          Name of the user under which maddy will run.
        '';
      };

      home = mkOption {
        type = types.path;
        default = "/var/lib/maddy";
        description = ''
          The directory where maddy will create files.
          Make sure it is writable.
        '';
      };

      confFile = mkOption {
        type = types.path;
        default = "/etc/maddy/maddy.conf";
        description = ''
          The path maddys config
        '';
      };
    };
  };

  config = mkIf cfg.enable {
    systemd.tmpfiles.rules = [ "d /run/maddy 0750 maddy maddy -" ];
    systemd.services.maddy = {
      wantedBy = [ "multi-user.target" ];
      after = [ "network.target" ];
      description = "Start the maddy mail server.";
      serviceConfig = {
        User = "${cfg.user}";
        Group = "${cfg.group}";
        ExecStart = ''
          ${pkgs.maddy}/bin/maddy -config ${cfg.confFile}
        '';
        AmbientCapabilities = "cap_net_bind_service";
        CapabilityBoundingSet = "cap_net_bind_service";
        Restart = "always";
      };
    };

    users.users.maddy = {
      description = "Maddy service user";
      name = cfg.user;
      group = cfg.group;
      home = cfg.home;
      createHome = true;
      isSystemUser = true;
    };
    users.groups = mkIf (cfg.group == "maddy") {
      maddy = pkgs.lib.mkForce {
        name = cfg.group;
      };
 };

    environment.systemPackages = [ pkgs.maddy ];
  };
}

```
