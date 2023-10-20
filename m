From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/soft-serve: init
Date: Fri, 20 Oct 2023 21:42:11 +0000
Message-ID: <242467.rc1367504302@nixpkgs.nixlore.dev>
In-Reply-To: <242467.patch.77f7b5a3e5cf@nixpkgs.nixlore.dev>
References: <242467@nixpkgs.nixlore.dev> <242467.patch.77f7b5a3e5cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242467#discussion_r1367504302
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/soft-serve.nix b/nixos/tests/soft-serve.nix
> @@ -0,0 +1,98 @@
> [...]
> +          client.succeed(f"{GIT} remote add origin git@server:test")
> +          client.succeed(f"GIT_SSH_COMMAND='{SSH_COMMAND}' {GIT} push -u origin master")
> +          client.execute("rm -r /tmp/test")
> +
> +      server.wait_for_open_port(HTTP_PORT)
> +
> +      with subtest("Connect to server via HTTP"):
> +          client.succeed(f"curl --connect-timeout 10 http://server:{HTTP_PORT}/")

same with grepping for a string here
