From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envoy: init
Date: Sat, 02 Apr 2022 22:29:04 +0000
Message-ID: <166894.rc841126283@nixpkgs.nixlore.dev>
In-Reply-To: <166894.patch.1b4b16e1bdc7@nixpkgs.nixlore.dev>
References: <166894@nixpkgs.nixlore.dev> <166894.patch.1b4b16e1bdc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166894#discussion_r841126283
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/envoy.nix b/nixos/modules/services/networking/envoy.nix
> @@ -0,0 +1,76 @@
> [...]
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.envoy ];
> +    users.groups._envoy = { };
> +    users.users._envoy = {
> +      description = "Envoy service user";
> +      group = "_envoy";
> +      isSystemUser = true;
> +    };

can this service run with `DynamicUser`? if so we could just skip allocating global uids/gids.
