From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/soft-serve: init
Date: Fri, 20 Oct 2023 21:44:45 +0000
Message-ID: <242467.rc1367505631@nixpkgs.nixlore.dev>
In-Reply-To: <242467.patch.77f7b5a3e5cf@nixpkgs.nixlore.dev>
References: <242467@nixpkgs.nixlore.dev> <242467.patch.77f7b5a3e5cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242467#discussion_r1367505631
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/soft-serve.nix b/nixos/tests/soft-serve.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +      server.wait_for_unit("soft-serve.service")
> +      server.wait_for_open_port(SSH_PORT)
> +
> +      with subtest("Get info"):
> +          status, test = client.execute(f"{SSH_COMMAND} server info")
> +          if status != 0:
> +              raise Exception("Failed to get info")

```suggestion
              raise Exception("Failed to get ssh info")
```
