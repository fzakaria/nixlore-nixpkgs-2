From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Mon, 05 Jul 2021 00:28:32 +0000
Message-ID: <119719.rc663578237@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.7b7f3dfbe4db@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.7b7f3dfbe4db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r663578237
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/seafile.nix b/nixos/tests/seafile.nix
> @@ -0,0 +1,120 @@
> [...]
> +          server.wait_for_file("/run/seafile/seafile.sock")
> +
> +      with subtest("start seahub"):
> +          server.wait_for_unit("seahub.service")
> +          server.wait_for_unit("nginx.service")
> +          server.wait_for_file("/run/seahub/gunicorn.sock")
> +
> +      with subtest("client1 connect"):

small seahub smoke test, part 2:
check whether the Log In page of SeaHub can be retrieved.

```suggestion
      with subtest("client1 fetch seahub page"):
          client1.succeed("curl -L http://server | grep 'Log In' >&2")
      
      with subtest("client1 connect"):
```
