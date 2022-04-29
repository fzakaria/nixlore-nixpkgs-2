From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/networkd: reimplement useDHCP in a sensible way
Date: Fri, 29 Apr 2022 09:52:53 +0000
Message-ID: <167327.rc861658565@nixpkgs.nixlore.dev>
In-Reply-To: <167327.rc859620508@nixpkgs.nixlore.dev>
References: <167327@nixpkgs.nixlore.dev> <167327.rc859620508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167327#discussion_r861658565
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -139,6 +139,25 @@ let
> [...]
> +        start_all()
> +        client.wait_for_unit("multi-user.target")
> +        client.wait_until_succeeds("ip addr show dev eth1 | grep '192.168.1'")
> +        client.shell_interact()
> +        client.succeed("ping -c 1 192.168.1.1")
> +        router.succeed("ping -c 1 192.168.1.1")
> +        router.succeed("ping -c 1 192.168.1.2")
> +        router.succeed("ping -c 1 192.168.1.2")

I think this should be `client.succeed` here @lheckemann .
