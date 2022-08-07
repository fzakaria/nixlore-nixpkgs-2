From: "majewsky" <majewsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] portunus: init at 1.1.0-beta.2, nixos/portunus: init
Date: Sun, 07 Aug 2022 16:00:14 +0000
Message-ID: <182382.rc939688890@nixpkgs.nixlore.dev>
In-Reply-To: <182382.patch.49da90755b3c@nixpkgs.nixlore.dev>
References: <182382@nixpkgs.nixlore.dev> <182382.patch.49da90755b3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182382#discussion_r939688890
X-GitHub-Login: majewsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/portunus.nix b/nixos/modules/services/misc/portunus.nix
> @@ -0,0 +1,281 @@
> [...]
> +        description = "The OpenLDAP package to use.";
> +      };
> +
> +      searchUserName = mkOption {
> +        type = types.str;
> +        default = "";
> +        example = "cn=admin,dc=example,dc=org";
> +        description = "The DN of search user";

I suggest that this documentation explain which type of user account is meant here:
```suggestion
        description = "The login name of the search user. This user account must be configured in Portunus either manually or via seeding.";
```
