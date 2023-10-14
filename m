From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sat, 14 Oct 2023 15:30:46 +0000
Message-ID: <260006.rc1359441298@nixpkgs.nixlore.dev>
In-Reply-To: <260006.rc1359203867@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.rc1359203867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1359441298
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -1,887 +1,675 @@
> [...]
> -      description = lib.mdDoc "Send a message to users when they log in";
> +    environmentFile = mkOption {
> +      type = with types; nullOr path;
> +      default = null;
> +      description = mdDoc ''
> +        File which may contain secrets in the format of an EnvironmentFile as described
> +        by systemd.exec(5). The key for each secret must have a prefix of `ENV_` to be
> +        utilized by the Prosody configuration file.

oof... just checked some earlier tests i ran and the environment file shouldn't have the `ENV_` prefix... :sweat:
