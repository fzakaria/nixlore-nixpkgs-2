From: "gray-heron" <gray-heron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] NixOS `networking.nat`: only port-forward traffic destined for externalIP
Date: Mon, 11 Sep 2023 20:22:46 +0000
Message-ID: <254025.c1714524733@nixpkgs.nixlore.dev>
In-Reply-To: <254025@nixpkgs.nixlore.dev>
References: <254025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254025#issuecomment-1714524733
X-GitHub-Login: gray-heron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yes, nftables needs the same change of course.

@samhug Good catch with IPv6.

> An alternative approach would be to add a new optional field in [networking.nat.forwardPorts](https://search.nixos.org/options?channel=unstable&show=networking.nat.forwardPorts) (maybe sourceAddress or externalAddress?)

Originally I've been thinking the same, but I couldn't imagine a reasonable usecase where someone needs to force a particular address for outbound connections, but at the same needs to catch inbound connections on _all_ addresses. Also with the approach you suggest, the external address becomes very redundant:
```nix
  networking.nat = {
    enable = true;
    internalInterfaces = ["ve-+"];
    externalInterface = "enp41s0";
    externalIP = "123.123.123.123";

    forwardPorts = [
      {
        destination = "192.168.100.2:443";
        proto = "tcp";
        sourcePort = 443;
        loopbackIPs = [ "123.123.123.123" ];
        externalDestinationIP = "123.123.123.123";
      }
      {
        destination = "192.168.100.2:80";
        proto = "tcp";
        sourcePort = 80;
        loopbackIPs = [ "123.123.123.123" ];
        externalDestinationIP = "123.123.123.123";
      }
    ];
  };
 ```

> I'm not sure how difficult that would be to implement

For iptables it's trivial. For nftables tho, I will have to do some changes, i.e. remove this `fwdMap` logic https://github.com/NixOS/nixpkgs/blob/6e43623224c463088434e0b4ebd60e80e89806fb/nixos/modules/services/networking/nat-nftables.nix#L46 , and generate a separate entry for each individual port forward. Unless it's possible to have arbitrary combinations of `dport`s and `daddr`s within one entry, but I don't think so.

I'm quite new here, so I'm not sure how to wager a change in semantics vs. making it more intuitive, but I can implement any approach you think is better.

So let me know if I should be fixing IPv6 in the current approach, or implement `externalDestinationIP`.
