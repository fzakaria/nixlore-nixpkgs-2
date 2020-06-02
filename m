From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-neb: init
Date: Tue, 02 Jun 2020 00:05:02 +0000
Message-ID: <89327.rc433551216@nixpkgs.nixlore.dev>
In-Reply-To: <89327.rc433544023@nixpkgs.nixlore.dev>
References: <89327@nixpkgs.nixlore.dev> <89327.rc433544023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89327#discussion_r433551216
X-GitHub-Login: aanderse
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

Yeah the solution wouldn't be pretty. Some modules will read the password on startup and then copy+paste+modify the generated configuration file replacing any secrets in a protected directory. Using `DynamicUser` adds additional complications. Secrets management in NixOS is not an easy thing, unfortunately.
