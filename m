From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Tue, 07 Mar 2023 10:43:09 +0000
Message-ID: <219906.rc1127672037@nixpkgs.nixlore.dev>
In-Reply-To: <219906.rc1127277065@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev> <219906.rc1127277065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#discussion_r1127672037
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

> Don't know what you mean with the tmpfiles entries.

this:
```nix
    systemd.tmpfiles.rules = [
      "d '${cfg.stateDir}' 0750 ${cfg.user} woodpecker - -"
    ];
```
if you use `StateDirectory=` and `StateDirectoryMode=` systemd will do this automatically.

> DynamicUser shouldn't matter since all the code the pipeline executes get executed in oci containers with for example docker or podman.

even if it doesn't resolve a security threat it would be nice to use DynamicUser anyway. there may be obstacles that prevent using it, but not allocating system users for services where possible is good practice to get into (and systemd automatically applies hardening to the unit, which is almost universally beneficial)
