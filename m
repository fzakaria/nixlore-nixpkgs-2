From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bootspec: adopt the merged RFC-0125
Date: Tue, 04 Apr 2023 14:09:04 +0000
Message-ID: <224489.rc1157316275@nixpkgs.nixlore.dev>
In-Reply-To: <224489.patch.29533cdf4939@nixpkgs.nixlore.dev>
References: <224489@nixpkgs.nixlore.dev> <224489.patch.29533cdf4939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224489#discussion_r1157316275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
> @@ -79,9 +75,18 @@ let
> [...]
> +      // { default = true; };
> +    enableValidation = lib.mkEnableOption (
> +      lib.mdDoc ''the validation of bootspec documents for each build.
> +
> +      This will introduce Go in the build-time closure as we are relying on [Cuelang](https://cuelang.org/) for schema validation.
> +      Enable this option if you want to ascertain that your documents are correct.
> +      ''
> +    ) // { default = false; };

This is the default already
