From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: Switch to the new Quarkus version of Keycloak
Date: Wed, 06 Apr 2022 06:49:35 +0000
Message-ID: <167378.rc843531028@nixpkgs.nixlore.dev>
In-Reply-To: <167378.rc843264296@nixpkgs.nixlore.dev>
References: <167378@nixpkgs.nixlore.dev> <167378.rc843264296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167378#discussion_r843531028
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -268,67 +264,186 @@ in
> [...]
> +                A special syntax can be used to allow command line Java system
> +                properties to override the value: ''${property.name:value}
> +              '';
> +            };
> +
> +            http-relative-path = mkOption {
> +              type = str;
> +              default = if versionAtLeast config.system.stateVersion "22.05" then "" else "/auth";

Yeah, I suppose the alternative would be to just make it very clear that the user must make the choice. Since the `frontendUrl` option is removed, which will prompt users to look at this option, maybe that's preferable.
