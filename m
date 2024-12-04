From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin: NVENC ffmpeg fails when called by jellyfin but works as user
Date: Wed, 04 Dec 2024 21:25:57 +0000
Message-ID: <141298.c2518593997@nixpkgs.nixlore.dev>
In-Reply-To: <141298@nixpkgs.nixlore.dev>
References: <141298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141298#issuecomment-2518593997
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As this issue i still open, I will shamelessly bump. I have the exact same issue as the original poster. Transcoding on an NVIDIA GPU works as root and as a regular user but the `jellyfin` service does not have access. I had to completely overwrite the `systemd` service definition of `nixpkgs` to finally get it working. See below.

~~~nix
# TODO: Configuration from NixOS does not work due to some hardening
# Or user permissions, group permissions, file permissions. Who knows.
{ config, lib, ... }:

let cfg = config.services.jellyfin;

in {

  services.jellyfin = {
    enable = false;
    dataDir = "/var/lib/jellyfin";
    configDir = "/var/lib/jellyfin/config";
    logDir = "/var/lib/jellyfin/log";
    cacheDir = "/var/lib/jellyfin/cache";
    user = "root";
  };
  systemd = {
    tmpfiles.settings.jellyfinDirs = {
      "${cfg.dataDir}"."d" = {
        mode = "777";
        user = "root";
      };
      "${cfg.configDir}"."d" = {
        mode = "777";
        user = "root";
      };
      "${cfg.logDir}"."d" = {
        mode = "777";
        user = "root";
      };
      "${cfg.cacheDir}"."d" = {
        mode = "777";
        user = "root";
      };
    };
    services = {
      jellyfin = { enable = false; };
      jellyfin-nialov = {
        description = "jellyfin-nialov Media Server";
        after = [ "network-online.target" ];
        wants = [ "network-online.target" ];
        wantedBy = [ "multi-user.target" ];

        serviceConfig = {
          Type = "simple";
          User = cfg.user;
          WorkingDirectory = cfg.dataDir;
          ExecStart = "${
              lib.getExe cfg.package
            } --datadir '${cfg.dataDir}' --configdir '${cfg.configDir}' --cachedir '${cfg.cacheDir}' --logdir '${cfg.logDir}'";
          Restart = "on-failure";
          TimeoutSec = 15;
          SuccessExitStatus = [ "0" "143" ];
        };
      };
    };
  };
}
~~~

I tried all the tricks posted in previous posts of this/similar issues:

https://github.com/jellyfin/jellyfin/issues/6952
https://github.com/NixOS/nixpkgs/pull/149715
https://github.com/NixOS/nixpkgs/pull/108224
https://github.com/NixOS/nixpkgs/pull/175439
https://github.com/NixOS/nixpkgs/issues/356535

But none of them worked. I tried to figure out which exact `systemd` hardening flag caused the problem but eventually just went with this nuclear option as I did not have the motivation to debug it until the end.

My suggestion is, if it seems like others run into this same issue, that the hardening is significantly reduced from the `jellyfin` service by default or an option is created that can be used to disable all the hardening so that people can see if the hardening is the cause for issues. There are many other hard to debug things about NVIDIA GPUs, so it would probably be nice if the default hardening of the `nixpkgs` `jellyfin` service unit was not one of them. Especially as it is not mentioned in the documentation of it.
