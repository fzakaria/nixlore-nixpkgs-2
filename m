From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-neb: init
Date: Mon, 01 Jun 2020 23:58:44 +0000
Message-ID: <89327.rc433549455@nixpkgs.nixlore.dev>
In-Reply-To: <89327.rc433544023@nixpkgs.nixlore.dev>
References: <89327@nixpkgs.nixlore.dev> <89327.rc433544023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89327#discussion_r433549455
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-neb.nix b/nixos/modules/services/networking/go-neb.nix
> @@ -0,0 +1,53 @@
> [...]
> +    };
> +
> +    baseUrl = mkOption {
> +      type = types.str;
> +      description = "Public-facing endpoint that can receive webhooks.";
> +    };
> +
> +    config = mkOption {

The only secret worth protecting would be `clients.*.AccessToken`. I'm not sure how I would keep that out of the nix store when the program does not support reading secrets from dedicated files.
