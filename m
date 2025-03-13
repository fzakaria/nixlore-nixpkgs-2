From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Tube archivist
Date: Thu, 13 Mar 2025 18:23:15 +0000
Message-ID: <248397.c2722329554@nixpkgs.nixlore.dev>
In-Reply-To: <248397@nixpkgs.nixlore.dev>
References: <248397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248397#issuecomment-2722329554
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay. Here's my config with v0.5.0 (which doesn't need RedisJSON anymore)
```nix
{ config, pkgs, ... }:
let
  tubearchivistRedisConfig = config.services.redis.servers.tubearchivist;
in
{
  users.users.tubearchivist = {
    isSystemUser = true;
    uid = 985;
  };
  users.users.tubearchivist.group = "share";

  virtualisation.oci-containers.backend = "podman";
  virtualisation.podman.defaultNetwork.settings.dns_enabled = true;
  virtualisation.oci-containers.containers.tubearchivist = {
    image = "bbilly1/tubearchivist:v0.5.0";
    environment = {
      ES_URL = "http://127.0.0.1:9200";
      REDIS_CON = "redis://${tubearchivistRedisConfig.bind}:${builtins.toString tubearchivistRedisConfig.port}";
      HOST_UID = "${builtins.toString config.users.users.tubearchivist.uid}";
      HOST_GID = "${builtins.toString config.users.groups.share.gid}";
      TA_USERNAME = "tubearchivist";
      TA_PASSWORD = "verysecret";
      ELASTIC_PASSWORD = "verysecret";
      TA_HOST = "https://youraddress";
      TZ = config.time.timeZone;
    };
    volumes = [
      "/some/dir/tubearchivist:/youtube"
      "/var/cache/tubearchivist:/cache"
    ];
    extraOptions = [ "--network=host" ];
    # ports = [ "${builtins.toString port}:8000" ];
  };
  networking.firewall.allowedTCPPorts = [ 8000 ];

  # need elastic api reporting v8
  virtualisation.oci-containers.containers.tubearchivist-es = {
    image = "bbilly1/tubearchivist-es";
    environment = {
      ELASTIC_PASSWORD = "verysecret";
      ES_JAVA_OPTS = "-Xms1g -Xmx1g";
      "xpack.security.enabled" = "true";
      "discovery.type" = "single-node";
      "path.repo" = "/usr/share/elasticsearch/data/snapshot";
    };
    volumes = [ "/var/lib/tubearchivist/elasticsearch:/usr/share/elasticsearch/data" ];
    ports = [ "9200:9200" ];
  };

  services.redis.servers.tubearchivist.enable = true;
  services.redis.servers.tubearchivist.port = 6379;
}
```
Possible improvements:

* Play around with networking again to avoid using host.
* use `virtualisation.oci-containers.containers.<name>.environmentFiles` to set `ELASTIC_PASSWORD` for both containers outside of nix store
  * Similar for `TA_USERNAME` and `TA_PASSWORD`, I need to double check if they're used after you set your own users or just move it to secret env file anyway
* make tubearchivist and elastic run as non-root, might not bother if we just package it natively

The fact there was a manual migration required for the breaking change might suggest holding off on packaging until a v1 stabilizes
