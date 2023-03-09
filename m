From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Thu, 09 Mar 2023 14:00:56 +0000
Message-ID: <219906.rc1131071268@nixpkgs.nixlore.dev>
In-Reply-To: <219906.rc1130329619@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev> <219906.rc1130329619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#discussion_r1131071268
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/woodpecker/server.nix b/nixos/modules/services/continuous-integration/woodpecker/server.nix
> @@ -0,0 +1,104 @@
> [...]
> +    services.woodpecker-server = {
> +      enable = lib.mkEnableOption (lib.mdDoc "the Woodpecker-Server, a CI/CD application for automatic builds, deployments and tests");
> +      package = lib.mkPackageOptionMD pkgs "woodpecker-server" { };
> +      stateDir = lib.mkOption {
> +        default = "/var/lib/woodpecker-server";
> +        type = lib.types.str;
> +        description = lib.mdDoc "woodpecker data directory.";
> +      };

it's equal to the directory systemd creates the `StateDirectory` in, yes. (normally that'll always be `/var/lib`)
