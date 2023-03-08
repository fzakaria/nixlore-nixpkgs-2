From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Wed, 08 Mar 2023 02:45:42 +0000
Message-ID: <219906.rc1128906849@nixpkgs.nixlore.dev>
In-Reply-To: <219906.rc1127277065@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev> <219906.rc1127277065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#discussion_r1128906849
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/woodpecker/agent.nix b/nixos/modules/services/continuous-integration/woodpecker/agent.nix
> @@ -0,0 +1,78 @@
> [...]
> +    services.woodpecker-agent = {
> +      enable = lib.mkEnableOption (lib.mdDoc "Woodpecker-Agent executes tasks from the Woodpecker-Server");
> +      package = lib.mkPackageOptionMD pkgs "woodpecker-agent" { };
> +      stateDir = lib.mkOption {
> +        default = "/var/lib/woodpecker";
> +        type = lib.types.str;
> +        description = lib.mdDoc "woodpecker data directory.";
> +      };

the workin directory setting is completely independent from the state directory, so if it's needed in one case it's needed in all. that is expected and normal.

> Doesn't that take away the users flexibility to store stuff anywhere else then /var/lib/service?

no. very few actually want to relocate the state directory, and those who do can inject a `BindReadWrite` into the service to make `/var/lib/thing` as seen inside the service point to wherever they like. modules tend to optimize for the common case, and having all system state in `/var/lib` is more common than having it spread out :)
