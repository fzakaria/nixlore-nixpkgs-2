From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Fri, 10 Mar 2023 09:15:00 +0000
Message-ID: <219906.rc1132127278@nixpkgs.nixlore.dev>
In-Reply-To: <219906.rc1131950240@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev> <219906.rc1131950240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#discussion_r1132127278
X-GitHub-Login: Janik-Haag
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

```SupplementaryGroups``` expectes a list, and you could also use woodpecker with something like Kubernetes where you might need more then one extra Group. I would also leave the ```nullOr``` option, because when using a remote backend like the docker http socket you probably won't need any group.
