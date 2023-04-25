From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bootspec: adopt the merged RFC-0125
Date: Tue, 25 Apr 2023 09:34:58 +0000
Message-ID: <224489.rc1176261006@nixpkgs.nixlore.dev>
In-Reply-To: <224489.rc1175277506@nixpkgs.nixlore.dev>
References: <224489@nixpkgs.nixlore.dev> <224489.rc1175277506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224489#discussion_r1176261006
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
> @@ -79,9 +75,16 @@ let
> [...]
> +    enableValidation = lib.mkEnableOption (lib.mdDoc ''the validation of bootspec documents for each build.
> +      This will introduce Go in the build-time closure as we are relying on [Cuelang](https://cuelang.org/) for schema validation.
> +      Enable this option if you want to ascertain that your documents are correct.
> +      ''
> +    );
>  
>      extensions = lib.mkOption {
> +      # FIXME(RaitoBezarius): this is not enough to validate: extensions."osRelease" = drv; those are picked up by cue validation.

I don't think we have a type that says "attribute set, excluding derivations" (they are technically attribute sets).

On the other hand `attrs` is on its way to deprecation, we should probably use `attrsOf anything`.
