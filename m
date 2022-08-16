From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-autoconfig: init module
Date: Tue, 16 Aug 2022 17:06:16 +0000
Message-ID: <184973.rc947038763@nixpkgs.nixlore.dev>
In-Reply-To: <184973.rc936908595@nixpkgs.nixlore.dev>
References: <184973@nixpkgs.nixlore.dev> <184973.rc936908595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184973#discussion_r947038763
X-GitHub-Login: onny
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

Oh nice, didn't know about `DynamicUser`, this is really useful. Thanks for pointing this out!
