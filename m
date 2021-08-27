From: "gbiscuolo" <gbiscuolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failing upgrade from 22.0.0.11 to 22.1.0.1: Updates between multiple major versions and downgrades are unsupported
Date: Fri, 27 Aug 2021 11:18:40 +0000
Message-ID: <135544.c907128662@nixpkgs.nixlore.dev>
In-Reply-To: <135544@nixpkgs.nixlore.dev>
References: <135544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135544#issuecomment-907128662
X-GitHub-Login: gbiscuolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

> > * try to reproduce this with a fresh instance (i.e. setup a Nextcloud 22.0, try to upgrade it to 22.1) and if that triggered the bug as well, please share the config, the nixpkgs revisions you've used and the steps you made to reproduce.
> 
> This is the second thing I'm going to try because I really hope to have a working service ASAP.

I'm trying to make a fresh instance in a new container but I'm getting troubles, this is what I did:

1. I made a copy of the original database (pgsql) via `CREATE DATABASE cloudswcloud2 WITH TEMPLATE cloudswcloud OWNER cloudswcloud;`

2. I added a new container with this configuration:
```
containers.SW2cloud = {
 autoStart = true;
 privateNetwork = true;
 hostAddress = "192.168.200.10";
 localAddress = "192.168.200.99";
 config = { config, pkgs, ... }: {

  system = {
   stateVersion = "20.05";
  };

[OMISSIS]

  # WARNING: used **only** for first installation
  # further config (means parameters in config section) must be done via web UI
  # see https://nixos.org/nixos/manual/index.html#module-services-nextcloud-pitfalls-during-upgrade
  services.nextcloud = {
    enable = true;
    logLevel = 0;
    package = pkgs.nextcloud22.overrideAttrs (oldAttrs: rec {
      version = "22.0.0";
      name = "nextcloud-${version}";
      src = pkgs.fetchurl {
        url = "https://download.nextcloud.com/server/releases/nextcloud-${version}.tar.bz2";
	sha256 = "sha256-ORHTdUw3rKfJtfOys3UTwPK1u5ea8AgWwRF7Hu28XXo=";
      };
    });
    webfinger = true;
    autoUpdateApps.enable = false;
    hostName = "xtcloud.softwareworkers.it";
    https = true;
    maxUploadSize = "512M";
    config = {
      overwriteProtocol = "https";
      dbtype = "pgsql";
      dbhost = "pgsql001.local";
      dbuser = "cloudswcloud";
      dbname = "cloudswcloud2";
      dbpassFile = "/etc/nixos/secrets/xtcloud_dbpass";
      adminuser = "admin";
      adminpassFile = "/etc/nixos/secrets/xtcloud_adminpass";
    };
  };

  services.nginx.virtualHosts = {
    "xtcloud.softwareworkers.it" = {
      listen = [
        { addr = "0.0.0.0"; port = 80; extraParameters =  [ "proxy_protocol" ]; }
	{ addr = "[::]"; port = 80; extraParameters =  [ "proxy_protocol" ]; }
      ];
      extraConfig = "set_real_ip_from 192.168.0.0/16;\nreal_ip_header proxy_protocol;";
    };
  };

[OMISSIS]

 };
};

```

But when I start this service `nixos-container run SW2cloud -- systemctl restart nextcloud-setup` I get this errors in the logs:

```
Aug 27 13:01:29 SW2cloud systemd[1]: Starting nextcloud-setup.service...
Aug 27 13:01:29 SW2cloud nextcloud-setup-start[450]: Nextcloud is not installed - only a limited number of commands are available
Aug 27 13:01:29 SW2cloud nextcloud-setup-start[450]:                                      
Aug 27 13:01:29 SW2cloud nextcloud-setup-start[450]:   Command "upgrade" is not defined.
Aug 27 13:01:29 SW2cloud nextcloud-setup-start[450]:                                      
Aug 27 13:01:29 SW2cloud systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=1/FAILURE
Aug 27 13:01:29 SW2cloud systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
Aug 27 13:01:29 SW2cloud systemd[1]: Failed to start nextcloud-setup.service.

```

If I check the nextcloud status:

```
#$ nixos-container run SW2cloud -- nextcloud-occ status
Nextcloud is not installed - only a limited number of commands are available
  - installed: false
  - version: 22.0.0.11
  - versionstring: 22.0.0
  - edition: 
```

I think the problem is that `/var/lib/containers/SW2cloud/var/lib/nextcloud/config/config.php` is empty.

I tried to remove the NC service, reconfigure (`nixos-rebuild test`), remove the `/var/lib/containers/SW2cloud/var/lib/nextcloud/` directory and reinstall the NC service but it seems the result is the same.

Please any hint? Am I doing something wrong?


Thanks! Giovanni


What should I do?
