From: "oblique" <oblique@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Empty (but defined) bridges.*.interfaces = [ ] doesn't trigger restart of `network-setup` service on config switch
Date: Thu, 03 Apr 2025 21:17:39 +0000
Message-ID: <98311.c2776939163@nixpkgs.nixlore.dev>
In-Reply-To: <98311@nixpkgs.nixlore.dev>
References: <98311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98311#issuecomment-2776939163
X-GitHub-Login: oblique
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: Check my next comment.

~~A workaround:~~

```nix
  networking = {
    bridges = {
      # This is still needed
      br0.interfaces = [];
    };

    interfaces = {
      br0.ipv4.addresses = [{
        address = "10.10.10.1";
        prefixLength = 24;
      }];
    };
  };

  systemd.network.netdevs."10-br0" = {
    netdevConfig = {
      Name = "br0";
      Kind = "bridge";
    };
  };
```
