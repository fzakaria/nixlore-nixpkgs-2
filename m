From: "seghers" <seghers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MotionEye
Date: Fri, 04 Jun 2021 18:58:49 +0000
Message-ID: <117713.c854938943@nixpkgs.nixlore.dev>
In-Reply-To: <117713@nixpkgs.nixlore.dev>
References: <117713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117713#issuecomment-854938943
X-GitHub-Login: seghers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dear @peterhoeg
Could you share the common/lib.nix file?
``` nix
inherit (import <common/lib.nix> { inherit lib pkgs; }) secureService;
```
Or could I just remove the secureService parts? It builds when I remove it and make some changes(see below).

I've never used motion or motioneye. I would like to try it with 2 ipcams.

/etc/nixos/pkgs/motioneye.nix
/etc/nixos/modules/motioneye.nix
``` nix
#...
  defaultSettings = rec {
    log_path = "/var/log/motioneye";
    media_path = "/storage/DATA/motioneye";   # ADDED
#...
    package = mkOption {
      description = "Package";
      type = types.package;
      # default = pkgs.callPackage <pkgs/motioneye> { };
      default = pkgs.callPackage ../pkgs/motioneye.nix { };  # CHANGED
    };
#...
```
/etc/nixos/configuration.nix partial:
``` nix
{ ... }:
{
  imports = [
    # .....
    ./modules/motioneye.nix
  ];

  cfg.motioneye = {
    enable = true;
    openFirewall = true;
    # package = "../pkgs/motioneye"; #??
    # cameras = [ {
    #   enabled = true;
    #   id = 12345; #TODO
    #   location = "thecameraLocation"; #TODO
    #   url = "thecameraurl"; #TODO
    #   settings = { }; #TODO
    # } ];
    settings = { };
    # firstStreamingPort = 8080;
    # declarativeConfig = false;
    retention = "-";
    # mqtt = {
    #   enable = true;
    #   username = "username";
    #   password = "pass";
    # };
  };
}
```
