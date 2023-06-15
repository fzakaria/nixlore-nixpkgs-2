From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/buildkite-agents: simplify service definition
Date: Thu, 15 Jun 2023 22:45:26 +0000
Message-ID: <236778.rc1231604086@nixpkgs.nixlore.dev>
In-Reply-To: <236778.patch.75f419f222d5@nixpkgs.nixlore.dev>
References: <236778@nixpkgs.nixlore.dev> <236778.patch.75f419f222d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236778#discussion_r1231604086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
> @@ -1,8 +1,19 @@
> [...]
> +    concatStringsSep
> +    mapAttrsToList
> +    filterAttrs
> +    literalExpression
> +    literalMD
> +    optionalString
> +    mkRemovedOptionModule
> +    ;

IMO this is not improving anything. Either we prefix everything with lib. or keep it like it is.
