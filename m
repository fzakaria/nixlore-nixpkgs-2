From: "netpleb" <netpleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME renew fails if there is a local DNS server configured as the system resolver
Date: Thu, 08 May 2025 21:27:06 +0000
Message-ID: <106862.c2864358036@nixpkgs.nixlore.dev>
In-Reply-To: <106862@nixpkgs.nixlore.dev>
References: <106862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106862#issuecomment-2864358036
X-GitHub-Login: netpleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so for those who run into this issue and are trying to do the ACME stuff with a local DNS server (per the manual) but entirely within a declarative nixos container and then stumble on this issue, the only way the above workaround actually works (at least for me) is to have the following settings in the _container_'s config (shown here from the host's config):

```
containers.your-container-name-here = {
    privateNetwork = true;
    hostAddress = "10.11.11.1"; 
    localAddress = "10.11.11.2";

    config = { pkgs, ... }: {

      imports = [
        # make the acme cert services wait for BIND to load
        acmeBindRaceFixModule  # see https://github.com/NixOS/nixpkgs/issues/106862
      ];

      networking.useNetworkd = true;
      networking.useDHCP = false;

      systemd.network = {
        enable = true;
        networks = {
          "eth0" = {
            matchConfig.Name = "eth0";
       
            address = [ "10.11.11.2/24" ]; # must match "localAddress" defined above
            DHCP = "no";
            linkConfig.RequiredForOnline = true; # default: true

            # this was the crucial thing which was delaying
            # systemd-network-wait-online from being reached. 
            # Normally kernel assigns ipv6 link local addresses to interfaces automatically
            # but if you have `networking.enableIPv6 = false` in your config somewhere, then you
            # do not want systemd-network to do that, so we disable link local addressing for the interface:
            networkConfig.LinkLocalAddressing = "no";

            gateway = [ "10.11.11.1" ];
          };
        };
      };

    };
```
This all seemed to stem from the fact that elsewhere in the container and host I have `networking.enableIPv6 = false`. So the above is how to make things work while keeping that setting at `false`.

I hope this helps someone. It took way too long to figure this out!
