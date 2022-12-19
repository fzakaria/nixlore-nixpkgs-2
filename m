From: "BeneSim" <BeneSim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photoprism: 221102-905925b4d -> 221118-e58fee0fb
Date: Mon, 19 Dec 2022 08:15:23 +0000
Message-ID: <204521.c1357254765@nixpkgs.nixlore.dev>
In-Reply-To: <204521@nixpkgs.nixlore.dev>
References: <204521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204521#issuecomment-1357254765
X-GitHub-Login: BeneSim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @BeneSim I can't find any contact to you so I'm doing it through PRs :) Could you please share your config for NixOS container with photoprism? It's a pain to configure it for me due to nature of such apps. Thanks!

Sorry for the late response. Guess this isn't really the right place to discuss this, but maybe other people are looking for this as well.

I'm afraid that my config is very minimal and I haven't developed a sophisticated module for photoprism yet. Using most of the default options with a mariadb database  in a nixos container would look something like this:

```nix
containers.photoprism = let
  mysqlDataDir = "/var/lib/mysql";
in
  {
  autoStart = true;

  bindMounts = {
    "/import" = {
      hostPath = "/host/path/to/import";
      isReadOnly = false;
    };
    "/originals" = {
      hostPath = "/host/path/to/photos";
      isReadOnly = false;
    };
    "${mysqlDataDir}" = {
      hostPath = "/host/path/to/mysql-data";
      isReadOnly = false;
    };
  };

  config = { config, pkgs, ... }: let
    photoprismUser = "photoprism";
    photoprismGroup = photoprismUser;
    photoprismDatabase = "photoprism";
  in
    {
    # If you want to use a more recent version of photoprism. Otherwise skip this overlay
    # and use the version in 22.11 or unstable. The rest of the config should be compatible.
    nixpkgs.overlays =
      let
        owner = "BeneSim";
        branchname = "photoprism-221102-905925b4d-221118-e58fee0fb";
        pkgsReview = pkgs.fetchzip {
          url = "https://github.com/${owner}/nixpkgs/archive/${branchname}.tar.gz";
          sha256 = "sha256-3Q5hGLn14DeszCtctjvsW6R/JAz1bD3RfxARKP3zTig=";
        };
      in
      [
        (self: super: {
          review = import pkgsReview { overlays = [ ]; config = super.config; };
          photoprism = self.review.photoprism;
        })
      ];

    # I'm using a rather complicated network setup (not shown here), if you don't use privateNetwork
    # you should add this to the "host config"
    # networking.firewall.allowedTCPPorts = [ 2342 ];

    users.groups."${photoprismGroup}" = { };

    users.users."${photoprismUser}" = {
      isSystemUser = true;
      group = photoprismGroup;
      home = "/var/lib/photoprism";
    };

    # Added photoprism to the environment to be able to use the photoprism cli
    environment.systemPackages = with pkgs; [
      photoprism
    ];

    systemd.services.photoprism = {
      wantedBy = [ "multi-user.target" ];
      description = "Photoprism";
      environment = {
        PHOTOPRISM_ADMIN_PASSWORD = "supersecret";
        PHOTOPRISM_DATABASE_DRIVER = "mysql";
        PHOTOPRISM_DATABASE_NAME = photoprismDatabase;
        PHOTOPRISM_DATABASE_SERVER = "/run/mysqld/mysqld.sock";
        PHOTOPRISM_DATABASE_USER = photoprismUser;
      };
      serviceConfig = {
        User = photoprismUser;
        Group = photoprismGroup;
        ExecStart = "${pkgs.photoprism}/bin/photoprism start";
      };
    };

    services.mysql = {
      enable = true;
      dataDir = mysqlDataDir;
      package = pkgs.mariadb;
      ensureUsers = [
        {
          name = photoprismUser;
          ensurePermissions = {
            "${photoprismDatabase}.*" = "ALL PRIVILEGES";
          };
        }
      ];
      ensureDatabases = [
        photoprismDatabase
      ];
    };
    system.stateVersion = "22.05";
  };
};

```
