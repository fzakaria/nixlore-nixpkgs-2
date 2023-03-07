From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Tue, 07 Mar 2023 09:58:52 +0000
Message-ID: <219906.rc1127620133@nixpkgs.nixlore.dev>
In-Reply-To: <219906.rc1127277065@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev> <219906.rc1127277065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#discussion_r1127620133
X-GitHub-Login: Janik-Haag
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

Will have to look at the StateDir option, since the module was quiet heavily inspired by the gitea service and they weren't using it I didn't look at that to much. Don't know what you mean with the tmpfiles entries. DynamicUser shouldn't matter since all the code the pipeline executes get executed in oci containers with for example docker or podman.
