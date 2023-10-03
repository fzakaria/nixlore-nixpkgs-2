From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Tue, 03 Oct 2023 00:11:42 +0000
Message-ID: <254405.rc1343273487@nixpkgs.nixlore.dev>
In-Reply-To: <254405.rc1343226355@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev> <254405.rc1343226355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#discussion_r1343273487
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -324,74 +324,135 @@ in
> [...]
> +        type = types.bool;
> +
> +        default = cfg.flake.source != null;
> +        defaultText = "config.nixpkgs.flake.source != null";
> +
> +        description = mdDoc ''
> +          Whether to pin nixpkgs in the system-wide flake registry (`/etc/nix/registry.json`) to the
> +          version of nixpkgs that the NixOS system has been built with.

Nope. It is a string-with-context that introduces a simple dependency: 

```
nix-repl> nixosConfigurations.micro.options.nix.registry.value.nixpkgs.to
{ path = "/nix/store/c8cz4q0y6jw9qvjwk45nf6pvwysj7yn6-source"; type = "path"; }

nix-repl> :p builtins.getContext nixosConfigurations.micro.options.nix.registry.value.nixpkgs.to.path
{ "/nix/store/c8cz4q0y6jw9qvjwk45nf6pvwysj7yn6-source" = { path = true; }; }
```
