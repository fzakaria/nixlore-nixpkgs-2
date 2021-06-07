From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: init at 7.5.1
Date: Mon, 07 Jun 2021 12:42:24 +0000
Message-ID: <124506.rc646550954@nixpkgs.nixlore.dev>
In-Reply-To: <124506.patch.1a479a1fd105@nixpkgs.nixlore.dev>
References: <124506@nixpkgs.nixlore.dev> <124506.patch.1a479a1fd105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124506#discussion_r646550954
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

Not a user, but what does `0>` mean? Maybe this could be clearer?
