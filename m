From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: init module
Date: Mon, 29 Jun 2020 11:28:08 +0000
Message-ID: <91734.rc446897841@nixpkgs.nixlore.dev>
In-Reply-To: <91734.patch.210b0238e853@nixpkgs.nixlore.dev>
References: <91734@nixpkgs.nixlore.dev> <91734.patch.210b0238e853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91734#discussion_r446897841
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +      group = mkOption {
> +        type = types.str;
> +        description = "The group to run keycloak as.";
> +        default = "keycloak";
> +      };
> +
> +      extraFlags = mkOption {

Every option requires a `type`. The type here should probably be a list. You should change the `default = "";` to `default = [];` to reflect this.
