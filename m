From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad 2021.1 cannot connect to server
Date: Mon, 18 Sep 2023 19:43:15 +0000
Message-ID: <113589.c1724262264@nixpkgs.nixlore.dev>
In-Reply-To: <113589@nixpkgs.nixlore.dev>
References: <113589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113589#issuecomment-1724262264
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a lot of headache making a WireGuard setup work with systemd-networkd, where all traffic is sent through wg tunnel. After a long amount of fiddling, I could make it work only with `networking.firewall.checkReversePath = "loose";`. Here is the config that worked for me, so that future me (and others) may suffer less:

```nix
let
  address = "1.2.3.4,dead::beef";
  dns = [ "1.1.1.1" ];
  peerPk = "...";
  allowedIPs = "0.0.0.0/0,::0/0";
  endpoint = "my-vpn-provider.net:5300";
  firewallMark = 13;
  routeTable = 1000;
  # utils
  inherit (config.networking) hostName;
  skAttr = "wg-private-key-${hostName}";
  split = lib.strings.splitString ",";
in {
  age.secrets.${skAttr} = {
    file = ../secrets/${skAttr};
    owner = "systemd-network";
  };
  
  systemd.network =
    {
      netdevs."90-wg" = {
        netdevConfig.Kind = "wireguard";
        netdevConfig.Name = "wg-extern";
        wireguardConfig.PrivateKeyFile = config.age.secrets.${skAttr}.path;
        wireguardConfig.FirewallMark = firewallMark;
        wireguardConfig.RouteTable = routeTable;
        wireguardPeers = [
          {
            wireguardPeerConfig.AllowedIPs = split allowedIPs;
            wireguardPeerConfig.Endpoint = endpoint;
            wireguardPeerConfig.PublicKey = peerPk;
          }
        ];
      };
      networks."90-wg" = {
        inherit dns;
        address = split address;
        linkConfig.ActivationPolicy = "manual";
        matchConfig.Name = "wg-extern";
        networkConfig.LinkLocalAddressing = "no";
        networkConfig.DNSDefaultRoute = true;
        networkConfig.Domains = "~";
        routingPolicyRules = [
          {
            routingPolicyRuleConfig = {
              FirewallMark = firewallMark;
              InvertRule = true;
              Table = routeTable;
              Priority = 10;
            };
          }
        ];
      };
    };
  # otherwise the firwallmark stuff doesn't work
  networking.firewall.checkReversePath = "loose";
}
```
