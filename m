From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreddit: init at 0.10.1
Date: Fri, 30 Jul 2021 11:44:36 +0000
Message-ID: <113185.rc679861802@nixpkgs.nixlore.dev>
In-Reply-To: <113185.patch.1c5bdf76e978@nixpkgs.nixlore.dev>
References: <113185@nixpkgs.nixlore.dev> <113185.patch.1c5bdf76e978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113185#discussion_r679861802
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/libreddit.nix b/nixos/tests/libreddit.nix
> @@ -0,0 +1,19 @@
> [...]
> +    { pkgs, ... }:
> +    { services.libreddit.enable = true; };
> +
> +  testScript = ''
> +    machine.wait_for_unit("libreddit.service")
> +    machine.wait_for_open_port("8080")
> +    # The service wants to get data from https://www.reddit.com
> +    machine.succeed("curl http://localhost:8080/")

```suggestion
    machine.succeed("curl --fail http://localhost:8080/")
```

Else 404 will succeed.
