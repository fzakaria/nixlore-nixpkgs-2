From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ydotool: init module
Date: Thu, 31 Dec 2020 23:19:39 +0000
Message-ID: <107210.r560559203@nixpkgs.nixlore.dev>
In-Reply-To: <107210@nixpkgs.nixlore.dev>
References: <107210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107210#pullrequestreview-560559203
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not create a system user that has access to input and run the service with that user?

I personally have this in my configuration to use ydotool with libinput-gestures:

``` nix
let
  configFile = ...;
in
{
  # https://github.com/NixOS/nixpkgs/issues/70471
  # Chown&chmod /dev/uinput to owner:root group:input mode:0660
  boot.kernelModules = [ "uinput" ];
  services.udev.extraRules = ''
    SUBSYSTEM=="misc", KERNEL=="uinput", TAG+="uaccess", OPTIONS+="static_node=uinput", GROUP="input", MODE="0660"
  '';

  users.users.libinput-gestures = {
    group = "input";
    description = "libinput gestures/gebaard user";
    isSystemUser = true;
    inherit (config.users.users.nobody) home;
  };

  systemd.services.libinput-gestures = {
    description = "Touchpad gesture listener";
    reloadIfChanged = true;

    partOf = [ "graphical.target" ];
    requires = [ "graphical.target" ];
    after = [ "graphical.target" ];
    wantedBy = [ "graphical.target" ];

    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.libinput-gestures}/bin/libinput-gestures -c ${configFile}";
      #ExecStart = "${pkgs.gebaar-libinput}/bin/gebaard";
      #Environment = [ ''"XDG_CONFIG_HOME=${configFile}"'' ];
      User = config.users.users.libinput-gestures.name;
      Group = config.users.users.libinput-gestures.group;
    };
  };
}
```
