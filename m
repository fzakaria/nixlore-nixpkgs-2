From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [DRAFT] monica: init at 3.7.0 & nixos-module
Date: Wed, 05 Oct 2022 12:53:38 +0000
Message-ID: <162775.rc987887476@nixpkgs.nixlore.dev>
In-Reply-To: <162775.patch.2e7ea1d7c296@nixpkgs.nixlore.dev>
References: <162775@nixpkgs.nixlore.dev> <162775.patch.2e7ea1d7c296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162775#discussion_r987887476
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/monica.nix b/nixos/modules/services/web-apps/monica.nix
> @@ -0,0 +1,457 @@
> [...]
> +          isSystemUser = true;
> +        };
> +        "${config.services.nginx.user}".extraGroups = [ group ];
> +      };
> +      groups = mkIf (group == "monica") {
> +        monica = {};
> +      };
> +    };

Can `DynamicUser` be used instead?
