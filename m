From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Thu, 19 Jan 2023 12:06:30 +0000
Message-ID: <161805.c1396873450@nixpkgs.nixlore.dev>
In-Reply-To: <161805@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#issuecomment-1396873450
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

  services = {

    caddy = {
      enable = true;
      virtualHosts = {
        "dex.hostname" = {
          extraConfig = ''
            reverse_proxy 127.0.0.1:5556
          '';
        };
      };
    };
  };

  systemd.services.dex = {
    serviceConfig.StateDirectory = "dex";
  };
  
services.dex = {
    environmentFile = "/secrets/dex-env";
    enable = true;
    settings = {
      # External url
      issuer = "https://dex.hostname";

      storage = {
        type = "sqlite3";
        config.file = "/var/lib/dex/db.sqlite3";
      };

      web = {
        http = "127.0.0.1:5556";
      };

      # enablePasswordDB = true;
      staticClients = [
        {
          id = "outline";
          name = "Outline Client";
          redirectURIs = [ "https://hostname/auth/oidc.callback" ];
          secretFile = "/var/lib/dex/outline-oidc-secret";
        }
      ];
      
      connectors = []; 
    };
  };
}
```
Something along these lines

For connector configuration, read this: https://dexidp.io/docs/connectors/

I create a state directory due to Dex being highly confined in systemd service, and thus the easiest way to provide secrets to it in the runtime is to drop them in the state directory.
