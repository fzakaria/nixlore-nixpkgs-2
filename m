From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyd: init at 2.4.1
Date: Mon, 25 Mar 2024 14:34:24 +0000
Message-ID: <181361.c2018146424@nixpkgs.nixlore.dev>
In-Reply-To: <181361@nixpkgs.nixlore.dev>
References: <181361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181361#issuecomment-2018146424
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using evscript which doesn't have a module but the package is in nixpkgs, so I'm using my own module (which I should upstream!!)

I cannot remember and don't have any notes about *why* I decided on evscript but my needs are very basic, so it's entirely possible that it had to do with the fact that the script example from evscript upstream did almost everything I wanted.

Here's my module:

```nix
{ config, lib, pkgs, ... }:

let
  cfg = config.common.services.evscript;

  inherit (lib)
    concatStringsSep
    mkEnableOption mkIf mkOption types;

in
{
  meta.maintainers = with lib.maintainers; [ peterhoeg ];

  options.common.services.evscript = {
    enable = mkEnableOption "evscript";

    script = mkOption {
      description = "Configuration script";
      type = types.str;
      default = ''
        //! [events]
        //! keys = ['LEFTALT', 'ESC', 'LEFTSHIFT', '9', 'RIGHTSHIFT', '0']
        fn main() ~ evdevs, uinput {
          should_esc := false
          should_lshift := false
          should_rshift := false
          loop {
            evts := next_events(evdevs)
            for i {
              evt := evts[i]
              xcape(mut should_esc,    evt, KEY_LEFTALT(),    [KEY_ESC()])
              xcape(mut should_lshift, evt, KEY_LEFTSHIFT(),  [KEY_LEFTSHIFT(), KEY_9()])
              xcape(mut should_rshift, evt, KEY_RIGHTSHIFT(), [KEY_LEFTSHIFT(), KEY_0()])
            }
          }
        }
      '';
    };

    devices = mkOption {
      description = "Devices";
      type = types.listOf types.str;
      default = [ "/dev/input/by-path/platform-i8042-serio-0-event-kbd" ];
    };

    hosts = mkOption {
      description = "Enabled on hosts";
      type = types.listOf types.str;
      default = [ "!dolores" ];
    };
  };

  config = mkIf cfg.enable {
    assertions = [
      {
        assertion = (builtins.length cfg.devices) > 0;
        message = "You must specify a device for evscript to use.";
      }
    ];

    security.wrappers.evscript = {
      setuid = true;
      owner = "root";
      group = "root";
      source = lib.getExe pkgs.evscript;
    };

    systemd.user.services.evscript = {
      description = "evscript";
      wantedBy = [ "default.target" ];
      unitConfig.ConditionHost = mkIf ((builtins.length cfg.hosts) > 0) cfg.hosts;
      serviceConfig = {
        Type = "exec";
        ExecStart = concatStringsSep " " [
          "/run/wrappers/bin/evscript"
          "-f ${pkgs.writeText "evscript.dyon" cfg.script}"
          "-d ${concatStringsSep " " cfg.devices}"
        ];
        Restart = "on-failure";
        RestartSec = "2s";
        Slice = "session.slice";
      };
    };
  };
}
```
