From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/*: add trivial defaultText to options where applicable
Date: Fri, 26 Nov 2021 03:12:05 +0000
Message-ID: <147441.rc757204388@nixpkgs.nixlore.dev>
In-Reply-To: <147441.patch.25124556397b@nixpkgs.nixlore.dev>
References: <147441@nixpkgs.nixlore.dev> <147441.patch.25124556397b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147441#discussion_r757204388
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smokeping.nix b/nixos/modules/services/networking/smokeping.nix
> @@ -241,6 +241,10 @@ in
>            + FPing
>            binary = ${config.security.wrapperDir}/fping
>          '';
> +        defaultText = literalExpression ''
> +          + FPing
> +          binary = ''${config.security.wrapperDir}/fping
> +        '';

This is a string, not an expression.
