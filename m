From: "janydoe" <janydoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/woodpecker: refactor to multi-agents setup
Date: Thu, 23 Mar 2023 09:19:10 +0000
Message-ID: <221877.rc1145895683@nixpkgs.nixlore.dev>
In-Reply-To: <221877.patch.6048912d8bdb@nixpkgs.nixlore.dev>
References: <221877@nixpkgs.nixlore.dev> <221877.patch.6048912d8bdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221877#discussion_r1145895683
X-GitHub-Login: janydoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/woodpecker/agents.nix b/nixos/modules/services/continuous-integration/woodpecker/agents.nix
> @@ -0,0 +1,131 @@
> [...]
> +        example = [ "podman" ];
> +        description = lib.mdDoc ''
> +          Additional groups for the systemd service.
> +        '';
> +      };
> +
> +      environmentFile = lib.mkOption {
> +        type = lib.types.nullOr lib.types.path;

```suggestion
        type = lib.types.listOf lib.types.path;
        default = [];
```

I use many agenix files with environment variables to configure my woodpecker agent.
