From: "keithy" <keithy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add option to set GUI credentials
Date: Fri, 31 Mar 2023 22:36:17 +0000
Message-ID: <121811.c1492684936@nixpkgs.nixlore.dev>
In-Reply-To: <121811@nixpkgs.nixlore.dev>
References: <121811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121811#issuecomment-1492684936
X-GitHub-Login: keithy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
{ config, options, pkgs, lib, ... }:

with lib;
let  
  cfg = config.services.syncthing;

  setCredScript = pkgs.writers.writeBash "syncthing-set-gui-creds" ''
    ${config.services.syncthing.package}/bin/syncthing generate \
      --gui-user=${cfg.guiUser} --gui-password=- < ${cfg.guiPasswordFile}
    '';
in
{
  options.services.syncthing = {
    guiUser = mkOption {
      type = types.nullOr types.str;
      default = null;
      example = "admin";
      description = ''
          The gui users
      '';
    };
    guiPasswordFile = mkOption {
      type = types.nullOr types.str;
      default = null;
      example = "/run/secrets/syncthing.password";
      description = ''
          The gui password file
      '';
    };
  };

  config.systemd.services.syncthing = mkIf cfg.enable {
    serviceConfig = {
      ExecStartPre = mkIf (cfg.guiUser != null || cfg.guiPasswordFile != null) 
        "${setCredScript}";
    };
  };
}
```
