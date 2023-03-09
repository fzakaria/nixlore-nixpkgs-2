From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Thu, 09 Mar 2023 14:10:02 +0000
Message-ID: <219906.rc1131082305@nixpkgs.nixlore.dev>
In-Reply-To: <219906.rc1130329286@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev> <219906.rc1130329286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#discussion_r1131082305
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/woodpecker/agent.nix b/nixos/modules/services/continuous-integration/woodpecker/agent.nix
> @@ -0,0 +1,88 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    systemd.services = {
> +      woodpecker-agent = {
> +        description = "Woodpecker-Agent Service";
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "network-online.target" "podman.service" ];
> +        wants = [ "network-online.target" "podman.service" ];
> +        serviceConfig = {

@pennae 
Should I make this an Options since some people might also want to use docker?
