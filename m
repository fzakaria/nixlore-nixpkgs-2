From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/woodpecker: refactor to multi-agents setup
Date: Sun, 19 Mar 2023 21:38:56 +0000
Message-ID: <221877.rc1141475531@nixpkgs.nixlore.dev>
In-Reply-To: <221877.rc1141468581@nixpkgs.nixlore.dev>
References: <221877@nixpkgs.nixlore.dev> <221877.rc1141468581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221877#discussion_r1141475531
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/woodpecker/agents.nix b/nixos/modules/services/continuous-integration/woodpecker/agents.nix
> @@ -0,0 +1,134 @@
> [...]
> +      };
> +
> +      extraGroups = lib.mkOption {
> +        default = null;
> +        type = lib.types.nullOr (lib.types.listOf lib.types.str);
> +        example = [ "podman" ];
> +        description = lib.mdDoc ''
> +          Additional groups for the systemd service.

The agent can use `docker` or `podman` to run its docker containers.

And if the user ends up using the `next` version though `services.woodpecker-agents.<name>.package` then they can use an agent that runs the CI directly on the host, so adding whatever group might be necessary for those workflows, etc...
