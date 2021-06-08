From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: init at 7.5.1
Date: Tue, 08 Jun 2021 20:11:28 +0000
Message-ID: <124506.rc647760109@nixpkgs.nixlore.dev>
In-Reply-To: <124506.rc646551761@nixpkgs.nixlore.dev>
References: <124506@nixpkgs.nixlore.dev> <124506.rc646551761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124506#discussion_r647760109
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/frr.nix b/nixos/tests/frr.nix
> @@ -0,0 +1,96 @@
> [...]
> +                  gw.wait_until_succeeds("vtysh -c 'show ip route' | grep '^O>'")
> +
> +          with subtest("Test ICMP"):
> +              client.wait_until_succeeds("ping -c 3 server >&2")
> +
> +          with subtest("Test whether HTTP works"):
> +              server.wait_for_unit("httpd")
> +              client.succeed("curl --fail http://server/ >&2")

Removing the http test should be ok. Or use busybox? ...
