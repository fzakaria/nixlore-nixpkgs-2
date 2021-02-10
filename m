From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] nextcloud does not start
Date: Wed, 10 Feb 2021 11:34:26 +0000
Message-ID: <112640.c776646683@nixpkgs.nixlore.dev>
In-Reply-To: <112640@nixpkgs.nixlore.dev>
References: <112640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112640#issuecomment-776646683
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ pkgs, lib, ... }:
{
  services.nextcloud = {
    enable = true;
    hostName = "REDACTED";

    https = true;

    config = {
      dbtype    = "pgsql";
      dbuser    = "nextcloud";
      dbhost    = "/run/postgresql"; # used for unix auth
      dbname    = "nextcloud";
      adminpass = "REDACTED";
      adminuser = "REDACTED";
    };

    #autoUpdateApps = true;
    maxUploadSize  = "512M"; # default

    caching.redis = true;

    package = pkgs.nextcloud20;
  };

  # ensure that postgres is running *before* running the setup
  systemd.services."nextcloud-setup" = {
    requires = ["postgresql.service" "redis.service"];
    after = ["postgresql.service" "redis.service"];
  };

  networking.firewall.allowedTCPPorts = [ 80 443 ];
}
```
