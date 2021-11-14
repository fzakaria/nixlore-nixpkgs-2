From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jitsi-meet / jicofo uses old config file sip-communicator.properties (breaks secure domain auth)
Date: Sun, 14 Nov 2021 21:45:06 +0000
Message-ID: <141641.c968369375@nixpkgs.nixlore.dev>
In-Reply-To: <141641@nixpkgs.nixlore.dev>
References: <141641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141641#issuecomment-968369375
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

today i ran into the same issue.

this is what i came up with as a workaround:

```nix
        systemd.services.jicofo.environment.JAVA_SYS_PROPS =
          with lib;
          let
            jicofoProps = {
              # NOTE this is taken from nixpkgs/nixos/modules/services/networking/jicofo.nix
              "-Dnet.java.sip.communicator.SC_HOME_DIR_LOCATION" = "/etc/jitsi";
              "-Dnet.java.sip.communicator.SC_HOME_DIR_NAME" = "jicofo";
              "-Djava.util.logging.config.file" = "/etc/jitsi/jicofo/logging.properties";
              # NOTE this is added to add loading of new-style jicofo config
              "-Dconfig.file" = "/etc/jitsi/jicofo/jicofo.conf";
            };
          in
          mkForce (concatStringsSep " " (mapAttrsToList (k: v: "${k}=${toString v}") jicofoProps));

        environment.etc."jitsi/jicofo/jicofo.conf".text = ''
          jicofo {
            xmpp {
              client {
                client-proxy = focus.${hostName}
              }
            }
          }
        '';
      };
```

so this is my full configuration (note I'm running jitsi in a nixos-container): https://gist.github.com/betaboon/7eb0fce3fd4e6dfedd3ded6f6dff75b2
