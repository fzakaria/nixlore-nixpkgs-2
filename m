From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesurvey: 3.27.33+220125 -> 5.6.9+230306
Date: Wed, 26 Jun 2024 06:28:59 +0000
Message-ID: <222149.rc1654195923@nixpkgs.nixlore.dev>
In-Reply-To: <222149.rc1653731189@nixpkgs.nixlore.dev>
References: <222149@nixpkgs.nixlore.dev> <222149.rc1653731189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222149#discussion_r1654195923
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
> @@ -34,6 +34,24 @@ in
> [...]
> +    encryptionNonce = mkOption {
> +      type = types.str;
> +      default = "1ACC8555619929DB91310BE848025A427B0F364A884FFA77";
> +      description = lib.mdDoc ''
> +        This is a 24-byte nonce used to encrypt variables in the database.
> +        You _must_ change this from the default value.
> +      '';
> +    };

You're absolutely right, I apologize for this. I opened #322585 and will backport as far as possible.
