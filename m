From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services/loki: Loki: Cannot connect to Loki. Unexpected error
Date: Thu, 19 Nov 2020 08:50:43 +0000
Message-ID: <104257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104257
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting up the loki service with the following configuration

```
  services.loki = {
    enable = true;
    configuration = {
      auth_enabled = false;
      server = { http_listen_port = 3100; };
      ingester = {
        lifecycler = {
          address = "127.0.0.1";
          ring = {
            kvstore = { store = "inmemory"; };
            replication_factor = 1;
          };
          final_sleep = "0s";
        };
        chunk_idle_period = "5m";
        chunk_retain_period = "30s";
      };

      schema_config = {
        configs = [{
          from = "2020-05-15";
          store = "boltdb";
          object_store = "filesystem";
          schema = "v11";
          index = {
            prefix = "index_";
            period = "168h";
          };
        }];
      };

      storage_config = {
        boltdb = { directory = "/tmp/loki/index"; };

        filesystem = { directory = "/tmp/loki/chunks"; };
      };

      limits_config = {
        enforce_metric_name = false;
        reject_old_samples = true;
        reject_old_samples_max_age = "168h";
      };
    };
  };

  services.grafana.provision.datasources = [{
    name = "loki";
    type = "loki";
    url = "localhost:3100";
  }];
```

when trying to add the datasource in grafana I get the following error
`Loki: Cannot connect to Loki. Unexpected error`

I tried changing the url in the datasource to `http://127.0.0.1:3100` the error persists.

When I curl port `3100` I get a `404 page not found`

Here is my grafana config
`  services.grafana = { enable = true; };`

I have added a reverse proxy to grafana to serve on the `grafana` subdomain
here is my caddy config
```
{ config, lib, pkgs, ... }:

{
  services.caddy = {
    enable = true;
    ca =
      "https://acme-staging-v02.api.letsencrypt.org/directory"; # comment once tested
    email = "raphael@forunion.com";
    config = ''
      grafana.union.rocks {
        reverse_proxy 127.0.0.1:3000
      }
    '';
  };
}
```

Not sure what I'm missing here

@Mic92 @WilliButz I saw you were using the loki module.
I wonder what kind of config you have
I basically took the basic config from the grafana/loki website.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104257
