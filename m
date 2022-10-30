From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-networkd fails to configure extraVeth, probably due to a race condition
Date: Sun, 30 Oct 2022 12:26:31 +0000
Message-ID: <198639.c1296244981@nixpkgs.nixlore.dev>
In-Reply-To: <198639@nixpkgs.nixlore.dev>
References: <198639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198639#issuecomment-1296244981
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a reasonable workaround which confirms my race condition theory:

On the host:

```nix
  systemd.network = {
    enable = true;

    networks = {
      "32-veth-untrusted-bridge-test" = {
        name = "veth-u-br-test";
        bridge = [ "br-untrusted" ];
      };
      "33-veth-untrusted-test" = {
        name = "veth-u-test";
        DHCP = "no";
      };
    };

    netdevs = {
      "02-veth-untrusted-br-test" = {
        netdevConfig = {
          Kind = "veth";
          Name = "veth-u-br-test";
        };
        peerConfig = { Name = "veth-u-test"; };
      };
    };
  };
```

Inside the container:

```nix
    interfaces = [ "veth-u-test" ];

    config = { config, pkgs, ... }: {
      networking = {
        useNetworkd = true;
        useHostResolvConf = false;
      };

      systemd.network = {
        enable = true;

        networks = {
          "10-eth0" = {
            name = "eth0";
            DHCP = "ipv4";
            linkConfig = { MACAddress = "..."; };
            dhcpV4Config = {
              SendHostname = true;
              Hostname = "...";
            };
          };

          "11-vb-test-u" = {
            name = "veth-u-test";
            DHCP = "ipv4";
            linkConfig = { MACAddress = "..."; };
            dhcpV4Config = {
              SendHostname = true;
              Hostname = "...";
            };
          };
        };
      };

...

```
