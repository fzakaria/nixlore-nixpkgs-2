From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: init at 1.0.4
Date: Sat, 18 Dec 2021 16:22:45 +0000
Message-ID: <146795.c997225932@nixpkgs.nixlore.dev>
In-Reply-To: <146795@nixpkgs.nixlore.dev>
References: <146795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146795#issuecomment-997225932
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, so I've managed to get the socket working in the correct place, but still having some trouble.

``q=2914 error="exec: \"dbus-launch\": executable file not found in $PATH"``
``system_error="exec: \"/usr/bin/route\": permission denied"``

Here's a (local) modified service.
```
{ config, lib, pkgs, ... }:

with lib; let
  tetrd = pkgs.callPackage ../packages/tetrd.nix { };
  rootDir = "/run/tetrd";
in {
  options.services.tetrd.enable = mkEnableOption tetrd.meta.description;

  config = mkIf config.services.tetrd.enable {
    environment.systemPackages = [ tetrd ];

    systemd = {
      # Seems to need root access for /run/tetrd.sock, which seems to be hard-coded
      services.tetrd = {
        description = tetrd.meta.description;
        wantedBy = [ "multi-user.target" ];

        serviceConfig = {
          ExecStart = "${tetrd}/opt/Tetrd/bin/tetrd";
          RootDirectory = rootDir;
          RuntimeDirectory = "tetrd";
#          Restart = "always";
          BindPaths = [ "/run" "/var/log" ];

          BindReadOnlyPaths = [
            builtins.storeDir
            "${pkgs.nettools}/bin:${rootDir}/usr/bin"
#            "${pkgs.nettools}/bin/route:${rootDir}/usr/bin/route"
#            "${pkgs.nettools}/bin/ifconfig:${rootDir}/usr/bin/ifconfig"
          ];
        };
      };
    };
  };
}
```

I can't seem to get ``${rootDir}/usr/bin/{route,ifconfig}`` to be executable no matter what, and google doesn't seem to be cutting it. Might you have more advice @ju1m?
