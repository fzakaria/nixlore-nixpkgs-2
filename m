From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitter: init at unstable-2021-07-18
Date: Mon, 26 Jul 2021 19:21:52 +0000
Message-ID: <131255.rc676879486@nixpkgs.nixlore.dev>
In-Reply-To: <131255.patch.534dbcb28f65@nixpkgs.nixlore.dev>
References: <131255@nixpkgs.nixlore.dev> <131255.patch.534dbcb28f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131255#discussion_r676879486
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nitter.nix b/nixos/tests/nitter.nix
> @@ -0,0 +1,19 @@
> [...]
> +      config.hmacKey = "unsecured";
> +    };
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("nitter.service")
> +    machine.wait_for_open_port("8080")
> +    machine.succeed("curl http://localhost:8080/")

```suggestion
    machine.succeed("curl --fail http://localhost:8080/")
```
otherwise curl succeeds on 404...
