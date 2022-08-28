From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/endlessh-go: add module
Date: Sun, 28 Aug 2022 13:00:34 +0000
Message-ID: <187026.rc956725337@nixpkgs.nixlore.dev>
In-Reply-To: <187026.patch.99dc9b9c164a@nixpkgs.nixlore.dev>
References: <187026@nixpkgs.nixlore.dev> <187026.patch.99dc9b9c164a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187026#discussion_r956725337
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/endlessh-go.nix b/nixos/tests/endlessh-go.nix
> @@ -0,0 +1,58 @@
> [...]
> +    client = { pkgs, ... }: {
> +      environment.systemPackages = with pkgs; [ curl netcat ];
> +    };
> +  };
> +
> +  testScript = { nodes, ... }: ''
> +    def activate_specialisation(name: str):
> +        server.succeed(f"${nodes.server.config.system.build.toplevel}/specialisation/{name}/bin/switch-to-configuration test >&2")

```suggestion
        server.succeed(f"/run/booted-system/specialisation/{name}/bin/switch-to-configuration test")
```
