From: "felixscheinost" <felixscheinost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.14.1 -> 4.0.4
Date: Fri, 19 Feb 2021 13:14:28 +0000
Message-ID: <105983.rc579175467@nixpkgs.nixlore.dev>
In-Reply-To: <105983.patch.20f162fcf309@nixpkgs.nixlore.dev>
References: <105983@nixpkgs.nixlore.dev> <105983.patch.20f162fcf309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105983#discussion_r579175467
X-GitHub-Login: felixscheinost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
> @@ -78,17 +115,16 @@ in {
> [...]
> -              # enable encryption by default,
> -              # as sensitive login and Matomo data should not be transmitted in clear text.
> -              options.forceSSL.default = true;
> -              options.enableACME.default = true;
> -            }
> -        )
> -        );
> +        type = types.nullOr (types.submodule (recursiveUpdate

Those whitespace changes unnecessarily pollute the file history IMO.
