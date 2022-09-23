From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Fri, 23 Sep 2022 17:26:01 +0000
Message-ID: <191532.rc978901826@nixpkgs.nixlore.dev>
In-Reply-To: <191532.rc978847362@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.rc978847362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r978901826
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tandoor-recipes.nix b/nixos/modules/services/misc/tandoor-recipes.nix
> @@ -0,0 +1,147 @@
> [...]
> +      };
> +
> +      wantedBy = [ "multi-user.target" ];
> +
> +      preStart = ''
> +        ln -sf ${manage} tandoor-recipes-manage
> +
> +        # Auto-migrate on first run or if the package has changed

This is a copy-paste of the logic in `paperless-ngx`. Do you suggest I do a PR to make the same change over there?
