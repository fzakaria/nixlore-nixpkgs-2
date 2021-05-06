From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/_6tunnel: init
Date: Thu, 06 May 2021 17:47:11 +0000
Message-ID: <121895.rc627641504@nixpkgs.nixlore.dev>
In-Reply-To: <121895.patch.b62f6a18f6cd@nixpkgs.nixlore.dev>
References: <121895@nixpkgs.nixlore.dev> <121895.patch.b62f6a18f6cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121895#discussion_r627641504
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/6tunnel.nix b/nixos/tests/6tunnel.nix
> @@ -0,0 +1,41 @@
> [...]
> +    client.wait_for_unit("network.target")
> +    tunnel.wait_for_unit("6tunnel-80")
> +    tunnel.wait_for_unit("6tunnel-8080")
> +    webhost.wait_for_unit("httpd")
> +
> +    # test if we can curl the webserver
> +    client.succeed("curl http://tunnel:80/")
> +    client.succeed("curl http://tunnel:8080/")

I'd like to add stuff like
```
client.fail("curl http://webhost:80/")
```
but apparently in NixOS tests ...
