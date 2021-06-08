From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: init at 7.5.1
Date: Tue, 08 Jun 2021 11:19:08 +0000
Message-ID: <124506.rc647343066@nixpkgs.nixlore.dev>
In-Reply-To: <124506.rc646550954@nixpkgs.nixlore.dev>
References: <124506@nixpkgs.nixlore.dev> <124506.rc646550954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124506#discussion_r647343066
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/frr.nix b/nixos/tests/frr.nix
> @@ -0,0 +1,96 @@
> [...]
> +          for machine in client, router1, router2, server:
> +              machine.wait_for_unit("network.target")
> +
> +          with subtest("Wait for OSPF to form adjacencies"):
> +              for gw in router1, router2:
> +                  gw.wait_for_unit("ospfd")
> +                  gw.wait_until_succeeds("vtysh -c 'show ip ospf neighbor' | grep Full")
> +                  gw.wait_until_succeeds("vtysh -c 'show ip route' | grep '^O>'")

Yeah, it shows I'm not an FRR or Quagga user, more on the BIRD side. Which is why I think a comment would go a long way.
