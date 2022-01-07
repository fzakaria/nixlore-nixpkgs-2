From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/teleport: init + tests
Date: Fri, 07 Jan 2022 17:39:07 +0000
Message-ID: <153825.rc780421794@nixpkgs.nixlore.dev>
In-Reply-To: <153825.rc780420700@nixpkgs.nixlore.dev>
References: <153825@nixpkgs.nixlore.dev> <153825.rc780420700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153825#discussion_r780421794
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/teleport.nix b/nixos/tests/teleport.nix
> @@ -0,0 +1,86 @@
> [...]
> +      services.teleport.enable = true;
> +    };
> +  };
> +
> +  testScript = ''
> +    with subtest("start client after server is inititalized and accepting connections"):
> +        server.wait_for_open_port("3025")
> +        client.wait_for_open_port("3022")

```suggestion
    with subtest("simultaneously boot client and server"):
        client.start()
        server.wait_for_open_port("3025")
        client.wait_for_open_port("3022")
```
