From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add misskey package and module
Date: Sun, 27 Feb 2022 14:03:18 +0000
Message-ID: <161855.c1053565409@nixpkgs.nixlore.dev>
In-Reply-To: <161855@nixpkgs.nixlore.dev>
References: <161855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161855#issuecomment-1053565409
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now ready for review.

I considered adding abstractions for database/redis configuration, or a module documentation, but both of these made my head smoke too much because of the opinionated nature of these topics.

This is how my config looks using this module:

```nix
{ config, ... }:

{
  services.misskey = {
    enable = true;
    settings = {
      url = "https://mk.yuka.dev/";
      port = 11231;
      id = "aid";
      db = {
        host = "/run/postgresql";
        port = config.services.postgresql.port;
        user = "misskey";
        db = "misskey";
      };
      redis = {
        host = "localhost";
        port = config.services.redis.servers.misskey.port;
      };
    };
  };
  services.postgresql = {
    enable = true;
    ensureDatabases = [ "pleroma" ];
    ensureUsers = [
      {
        name = "misskey";
        ensurePermissions."DATABASE misskey" = "ALL PRIVILEGES";
      }
    ];
  };
  services.redis.servers.misskey = {
    enable = true;
    bind = "127.0.0.1";
    port = 16434;
  };
  # services.nginx.recommended* are set globally in another file
  services.nginx.virtualHosts."mk.yuka.dev" = {
    enableACME = true;
    forceSSL = true;
    locations = {
      "/" = {
        proxyPass = "http://127.0.0.1:${toString config.services.misskey.settings.port}/";
        proxyWebsockets = true;
      };
    };
  };
}
```

If someone wants to create a manual entry from that, I would be grateful.
