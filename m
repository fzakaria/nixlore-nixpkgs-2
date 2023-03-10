From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Fri, 10 Mar 2023 05:03:07 +0000
Message-ID: <219906.rc1131950240@nixpkgs.nixlore.dev>
In-Reply-To: <219906.patch.695bb3947269@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev> <219906.patch.695bb3947269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#discussion_r1131950240
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/woodpecker/agent.nix b/nixos/modules/services/continuous-integration/woodpecker/agent.nix
> @@ -0,0 +1,99 @@
> [...]
> +      woodpecker-agent = {
> +        description = "Woodpecker-Agent Service";
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "network-online.target" ];
> +        wants = [ "network-online.target" ];
> +        serviceConfig = {
> +          DynamicUser = true;
> +          SupplementaryGroups = lib.optional (cfg.extraGroups != null) cfg.extraGroups;

```suggestion
          SupplementaryGroups = lib.optionals (cfg.extraGroups != null) cfg.extraGroups;
```
`optional` wraps its second argument in a list, giving a list-of-list-of-string. it might even make sense to remove the `nullOr` from the type and default to an empty list instead.

that's the only complaint we still have :)
