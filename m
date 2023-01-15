From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.openssh: support freeform settings
Date: Sun, 15 Jan 2023 23:14:12 +0000
Message-ID: <193757.rc1070710057@nixpkgs.nixlore.dev>
In-Reply-To: <193757.rc1070680861@nixpkgs.nixlore.dev>
References: <193757@nixpkgs.nixlore.dev> <193757.rc1070680861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193757#discussion_r1070710057
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -346,26 +344,58 @@ in
> [...]
> -          If this option is set to no (the default) then only addresses and not host names may be used in
> -          ~/.ssh/authorized_keys from and sshd_config Match Host directives.
> -        '';
> +      settings = mkOption {
> +        description = lib.mdDoc "Verbatim contents of {file}`sshd_config`.";
> +        example = literalExpression ''{
> +          UseDns true;
> +        }'';

indeed, fixed it in https://github.com/NixOS/nixpkgs/pull/210998
