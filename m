From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: init module
Date: Wed, 22 Jul 2020 22:57:11 +0000
Message-ID: <91734.rc459129802@nixpkgs.nixlore.dev>
In-Reply-To: <91734.rc446894518@nixpkgs.nixlore.dev>
References: <91734@nixpkgs.nixlore.dev> <91734.rc446894518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91734#discussion_r459129802
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -0,0 +1,71 @@
> [...]
> +        type = types.package;
> +        default = pkgs.keycloak;
> +        defaultText = "pkgs.keycloak";
> +        example = literalExample "pkgs.keycloak";
> +        description = "Package that should be used for keycloak";
> +      };
> +
> +      jbossBaseDir = mkOption {

Is there no concept of `root` owned configuration under `/etc` that isn't modified at runtime? While some `java` apps follow this pattern many do not... but I thought there was at least some concept of configuration (not state) with `keycloak` like this. I defer to your knowledge as I don't know much about the application.
