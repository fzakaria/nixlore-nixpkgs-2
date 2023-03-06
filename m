From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: natively support oidc.client_secret_path
Date: Mon, 06 Mar 2023 14:18:06 +0000
Message-ID: <217482.rc1126482535@nixpkgs.nixlore.dev>
In-Reply-To: <217482.patch.2b168ba3f064@nixpkgs.nixlore.dev>
References: <217482@nixpkgs.nixlore.dev> <217482.patch.2b168ba3f064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217482#discussion_r1126482535
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -441,9 +448,6 @@ in {
>            export HEADSCALE_DB_PASS="$(head -n1 ${escapeShellArg cfg.settings.db_password_file})"
>          ''}
>  
> -        ${optionalString (cfg.settings.oidc.client_secret_file != null) ''

`client_secret_file` is a Nix module specific option, the option in headscale's config is called `client_secret_path` so removing this will break peoples configuration and we would need to mark it as replaced.
