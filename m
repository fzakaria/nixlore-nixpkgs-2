From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blocky: init
Date: Tue, 15 Feb 2022 01:23:15 +0000
Message-ID: <156763.rc806371584@nixpkgs.nixlore.dev>
In-Reply-To: <156763.rc804321005@nixpkgs.nixlore.dev>
References: <156763@nixpkgs.nixlore.dev> <156763.rc804321005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156763#discussion_r806371584
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/blocky.nix b/nixos/tests/blocky.nix
> @@ -0,0 +1,54 @@
> [...]
> +        minimalConf.wait_for_open_port(53)
> +        minimalConf.wait_for_open_port(4000)
> +
> +    with subtest("Bigger config test"):
> +        biggerConf.wait_for_unit("blocky.service")
> +        biggerConf.wait_for_open_port(53)
> +        biggerConf.wait_for_open_port(5000)
> +        biggerConf.succeed("dig @127.0.0.1 printer.lan")

This doesn't actually prove that address mapping works. You should put in what I had.
