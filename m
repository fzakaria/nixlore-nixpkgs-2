From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: init module
Date: Sat, 04 Jul 2020 17:39:22 +0000
Message-ID: <91734.rc449791505@nixpkgs.nixlore.dev>
In-Reply-To: <91734.rc446900808@nixpkgs.nixlore.dev>
References: <91734@nixpkgs.nixlore.dev> <91734.rc446900808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91734#discussion_r449791505
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -0,0 +1,71 @@
> [...]
> +      extraFlags = mkOption {
> +        description = "Extra flags to pass to the keycloak (standalone.sh) command.";
> +        default = "";
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {

Won't the dependency on `keycloak` pull `jre` in? Are you thinking of something else?
