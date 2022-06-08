From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signald: 0.13.1 -> 0.14.1 and add service
Date: Wed, 08 Jun 2022 08:41:20 +0000
Message-ID: <139472.c1149631563@nixpkgs.nixlore.dev>
In-Reply-To: <139472@nixpkgs.nixlore.dev>
References: <139472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139472#issuecomment-1149631563
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, yes, I’m using that module, although not via the repo (which is quite a lot of code!), but I locally include the module from #114419.
This is my config:
```nix
services.matrix-appservices.services = {
      signal = {
        format = "mautrix-python";
        package = pkgs.mautrix-signal;
        port = whatever;
        serviceDependencies = [ "signald.service" ];
        serviceConfig = {
          EnvironmentFile = "/etc/mautrix-signal/secrets";
          ReadWritePaths = [ "/var/lib/signald" ];
        };
        settings = {
          appservice = {
            provisioning.enabled = false;
            database = "postgres://mautrixsignal:$DBPASS@localhost/mautrixsignal?sslmode=disable";
          };

          bridge = {
            inherit permissions;
            relaybot.authless_portals = false;
            encryption = {
              allow = true;
              default = true;
            };
          };

          signal = {
            socket_path = "/run/signald/signald.sock";
            outgoing_attachment_dir = "/var/lib/signald/tmp";
          };
        };
      };
};

services.signald = {
  enable = true;
  user = "matrix-as-signal";
  group = "matrix-as-signal";
};

```
