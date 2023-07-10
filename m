From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Mon, 10 Jul 2023 12:17:26 +0000
Message-ID: <240982.c1628845221@nixpkgs.nixlore.dev>
In-Reply-To: <240982@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#issuecomment-1628845221
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I meant that pool6 is a property of siit and nat64, but if you share the same instance

> All instances that share stateness and namespace must have different names.

> whenever I shared the names where NAT64 stopped working and SIIT resumed working and vice-versa.

I did some research and I could not find a definite answer as to whether Jool
supports running SIIT and NAT64 instances simultaneously on the same namespace.
This [issue](https://github.com/NICMx/Jool/issues/224) seems to imply that it
now does, but it's not clearly documented anywhere I've looked.

I did some tests and I couldn't get both to run at all: only a single instance
can works correctly at time, regardless of the instance name. You can check in
the test below that SIIT works when NAT64 is commented out and v.v., but with
both enabled only one will work.

<pre>
  mixed = runTest {
    # This test combines a stateful NAT64 for an IPv6-only node to access the
    # IPv4 WAN and a SIIT with EAMT to allow IPv4 hosts to access the IPv6-only
    # server on the LAN
    name = "jool-mixed";
    meta.maintainers = with lib.maintainers; [ rnhmjoj ];

    # Border relay
    nodes.relay = {
      virtualisation.vlans = [ 1 2 ];

      # Enable packet routing
      boot.kernel.sysctl = {
        "net.ipv6.conf.all.forwarding" = 1;
        "net.ipv4.conf.all.forwarding" = 1;
      };

      networking.useDHCP = false;
      networking.interfaces = lib.mkVMOverride {
        eth1.ipv6.addresses = [ { address = "2001:db8:6::1"; prefixLength = 96; } ];
        eth2.ipv4.addresses = [ { address = "192.0.2.1";  prefixLength = 24; } ];
      };

      networking.jool.enable = true;
      networking.jool.siit.default.eamt = [
        { "ipv6 prefix" = "2001:db8:6::/120"; "ipv4 prefix" = "198.51.100.0/24"; }
        { "ipv6 prefix" = "2001:db8:4::/120"; "ipv4 prefix" = "192.0.2.0/24"; }
      ];
      networking.jool.nat64.default = {};
    };

    # IPv6 only node
    nodes.alice = {
      imports = [ ipv6Only (webserver 6 "Hello, Bob!") ];

      virtualisation.vlans = [ 1 ];
      networking.interfaces.eth1.ipv6 = {
        addresses = [ { address = "2001:db8:6::8"; prefixLength = 96; } ];
        routes    = [ { address = "::"; prefixLength = 0; via = "2001:db8:6::1"; } ];
      };
    };

    # IPv4 only node
    nodes.bob = {
      imports = [ ipv4Only (webserver 4 "Hello, Alice!") ];

      virtualisation.vlans = [ 2 ];
      networking.interfaces.eth1.ipv4 = {
        addresses = [ { address = "192.0.2.16"; prefixLength = 24; } ];
        routes    = [ { address = "198.51.100.0"; prefixLength = 24; via = "192.0.2.1"; } ];
      };
    };

    testScript = ''
      start_all()

      relay.wait_for_unit("jool-siit-sdefault.service")
      relay.wait_for_unit("jool-nat64-default.service")
      alice.wait_for_unit("network-addresses-eth1.service")
      bob.wait_for_unit("network-addresses-eth1.service")

      with subtest("Alice and Bob can ping using the relay"):
        alice.wait_until_succeeds("ping -c1 2001:db8:4::10")
        alice.wait_until_succeeds("ping -c1 64:ff9b::192.0.2.16")
        bob.wait_until_succeeds("ping -c1 198.51.100.8")

      with subtest("Alice can connect to Bob's webserver"):
        bob.wait_for_open_port(80)
        alice.succeed("curl -vvv http://[2001:db8:4::10] >&2")
        alice.succeed("curl --fail -s http://[2001:db8:4::10] | grep -q Alice")

      with subtest("Bob can connect to Alices's webserver"):
        alice.wait_for_open_port(80)
        bob.succeed("curl --fail -s http://198.51.100.8 | grep -q Bob")
    '';
  };
</pre>

Anyway, this setup is not standard and has limited applicability: you can
achieve pretty much the same with only NAT64 and static BIB entries, provided
you only care about ICMP/UDP/TCP.

> it's a pretty big deal and "Why is my ping not working" does not sound the
> same as "NAT64 cannot work on the same machine except if you use network
> namespaces and veth pairs (NBT)". But YMMV.

Note that it's also mentioned in the NAT64 and SIIT tutorials and there's
another [article](https://nicmx.github.io/Jool/en/node-based-translation.html)
that explain how to set it up. It's a bit contrived, but it should work.

> Yeah, I just meant to make it part of our own documentation

I added a link to both SIIT and NAT64 tutorials in the descriptions referencing
the troubleshooting section. I think more consideration are better left to a
section of the NixOS manual, I hope to write one if this module turns out well.

> I ended up dropping Jool for now because it does not fit in my usecases

Yeah, clatd is probably more appropriate for a local translation.
