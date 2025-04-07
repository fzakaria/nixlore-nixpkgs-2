From: "oblique" <oblique@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Empty (but defined) bridges.*.interfaces = [ ] doesn't trigger restart of `network-setup` service on config switch
Date: Mon, 07 Apr 2025 16:10:20 +0000
Message-ID: <98311.c2783889632@nixpkgs.nixlore.dev>
In-Reply-To: <98311@nixpkgs.nixlore.dev>
References: <98311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98311#issuecomment-2783889632
X-GitHub-Login: oblique
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out the workaround I wrote above doesn't always work and I don't understand why.
However I found a proper solution. The empty `interfaces` is supported when `useNetworkd` is enabled.
This is my config:

```nix
  networking = {
    useNetworkd = true;

    bridges = {
      containers0.interfaces = [ ];
    };

    interfaces = {
      eth0.ipv4.addresses = [
        {
          address = "192.168.0.2";
          prefixLength = 24;
        }
      ];

      containers0.ipv4.addresses = [
        {
          address = "10.10.10.1";
          prefixLength = 24;
        }
      ];
    };

    defaultGateway = {
      address = "192.168.0.1";
      interface = "eth0";
    };

    nameservers = [ "192.168.0.1" ];

    nat = {
      enable = true;
      internalInterfaces = [ "containers0" ];
      externalInterface = "eth0";
    };

    firewall.enable = true;
  };
```
