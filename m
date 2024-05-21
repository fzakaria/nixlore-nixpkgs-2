From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Tue, 21 May 2024 15:30:30 +0000
Message-ID: <251598.rc1608534892@nixpkgs.nixlore.dev>
In-Reply-To: <251598.rc1608493162@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev> <251598.rc1608493162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#discussion_r1608534892
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -207,10 +295,268 @@ in
> [...]
> +                Maps kanidm groups to additionally returned oauth scopes.
> +                See [Scope Relations](https://kanidm.github.io/kanidm/stable/integrations/oauth2.html#scope-relationships) for more information.
> +              '';
> +              type = lib.types.attrsOf (lib.types.listOf lib.types.str);
> +              default = {};
> +            };
> +
> +            removeOrphanedClaimMaps = lib.mkOption {

This is not unused, like most of the options inside groups, users, .. it will be serialized to json and used by the provisioning utility
