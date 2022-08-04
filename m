From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-autoconfig: init module
Date: Thu, 04 Aug 2022 15:24:43 +0000
Message-ID: <184973.rc937928473@nixpkgs.nixlore.dev>
In-Reply-To: <184973.rc936908595@nixpkgs.nixlore.dev>
References: <184973@nixpkgs.nixlore.dev> <184973.rc936908595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184973#discussion_r937928473
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-autoconfig.nix b/nixos/modules/services/networking/go-autoconfig.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +    systemd = {
> +      services.create_ap = {
> +        wantedBy = [ "multi-user.target" ];
> +        description = "Create AP Service";
> +        after = [ "network.target" ];
> +        restartTriggers = [ configFile ];
> +        serviceConfig = {

no, really. can this be hardened? there's no reason this has to run as root with full system access to serve what we remember as being mostly static files. at the very least we should set `DynamicUser` unless that's absolutely impossible.
