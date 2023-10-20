From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/soft-serve: init
Date: Fri, 20 Oct 2023 21:41:39 +0000
Message-ID: <242467.rc1367504011@nixpkgs.nixlore.dev>
In-Reply-To: <242467.patch.77f7b5a3e5cf@nixpkgs.nixlore.dev>
References: <242467@nixpkgs.nixlore.dev> <242467.patch.77f7b5a3e5cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242467#discussion_r1367504011
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/soft-serve.nix b/nixos/tests/soft-serve.nix
> @@ -0,0 +1,98 @@
> [...]
> +          client.succeed(f"curl --connect-timeout 10 http://server:{HTTP_PORT}/")
> +
> +      with subtest("Clone via HTTP"):
> +          client.succeed(f"git clone http://server:{HTTP_PORT}/test /tmp/test")
> +
> +      with subtest("Connect to server via HTTP to get stats"):
> +          server.wait_for_open_port(STATS_PORT)
> +          client.succeed(f"curl --connect-timeout 10 http://server:{STATS_PORT}/")

piping the curl output in to a grep and checking if a certain string is returned.
