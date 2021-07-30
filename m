From: "firestack" <firestack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: innernet (open-source, Rust, tailscale-alternative)
Date: Fri, 30 Jul 2021 01:35:00 +0000
Message-ID: <118005.c889564831@nixpkgs.nixlore.dev>
In-Reply-To: <118005@nixpkgs.nixlore.dev>
References: <118005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118005#issuecomment-889564831
X-GitHub-Login: firestack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote this module based on the above innernet systemd service config and combining the wireguard enable

I was having difficulty implementing the /etc "server configuration|interface" files due to being unable to progress past the error message `error: stack overflow (possible infinite recursion)`

I don't really have a clear enough understanding of how to debug this that I do not know how to continue developing or improving this from here.
```nix
{ lib, config, pkgs, ... }: with lib; with attrsets; {
  options.services.innernet = {
    enable = mkEnableOption "innernet-server service";

    server = let module = {
        source = mkOption {
          description = ''
            Configuration of the path, text, or symlink which represents
            the configuration for this server, located at
            `/etc/innernet-server/$\{serverName}.conf`
            ! CONTAINS PRIVATE KEYS !
          '';
          # to be expanded to essentially be an alias over env.etc.<innernet-server/{}.conf>
          type = types.path;
        };

      }; in mkOption {
        default = {};
        description = ''
          Innernet-server instance configuration
        '';
        type = with lib.types; attrsOf (submodule module);
      };
  };

  config = let cfg = config.services.innernet; in lib.mkIf cfg.enable {
    networking.wireguard.enable = true;

    systemd.services = mapAttrs'
      (server: serverCfg: nameValuePair "innernet-server-${server}" {
        description = "innernet-server for interface ${server}";
        wantedBy = [ "multi-user.target" ];
        after = [ "network-online.target" "nss-lookup.target" ];
        wants = [ "network-online.target" "nss-lookup.target" ];
        path = with pkgs; [ iproute ];
        environment = { RUST_LOG = "info"; };
        serviceConfig = {
          Restart = "always";
          ExecStart = "${pkgs.innernet}/bin/innernet-server serve ${server}";
        };
      })
      (cfg.server);

    environment.etc = mapAttrs'
      (server: serverCfg: nameValuePair "innernet-server/${server}.conf" { text = ""; })
      cfg.server;
  };
}
```
