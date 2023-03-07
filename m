From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Tue, 07 Mar 2023 16:18:13 +0000
Message-ID: <219906.rc1128138393@nixpkgs.nixlore.dev>
In-Reply-To: <219906.rc1127277065@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev> <219906.rc1127277065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#discussion_r1128138393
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

Okay so when having statedir enabled and setting workdir to /var/lib/${statedir} the service can write, is that actually wanted? I looked at some other service definitions and found that they are doing it in the same way. Doesn't that take away the users flexibility to store stuff anywhere else then /var/lib/service?
