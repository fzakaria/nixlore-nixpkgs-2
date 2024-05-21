From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Tue, 21 May 2024 15:30:15 +0000
Message-ID: <251598.rc1608534518@nixpkgs.nixlore.dev>
In-Reply-To: <251598.rc1608488027@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev> <251598.rc1608488027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#discussion_r1608534518
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -207,10 +295,268 @@ in
> [...]
> +          If this is not given but provisioning is enabled, the idm_admin password will be reset on each restart.
> +        '';
> +        example = "/run/secrets/kanidm-idm-admin-password";
> +        default = null;
> +        type = lib.types.nullOr lib.types.path;
> +      };
> +
> +      autoRemove = lib.mkOption {

Oh this was an oversight, the utility actually supports this option but I forgot to provide the flag
