From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Dendrite: custom "package" option and upload dir bugfix
Date: Tue, 27 Jun 2023 09:30:06 +0000
Message-ID: <199247.rc1243427011@nixpkgs.nixlore.dev>
In-Reply-To: <199247.patch.88b9d57d8bc2@nixpkgs.nixlore.dev>
References: <199247@nixpkgs.nixlore.dev> <199247.patch.88b9d57d8bc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199247#discussion_r1243427011
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/dendrite.nix b/nixos/modules/services/matrix/dendrite.nix
> @@ -4,10 +4,17 @@ let
> [...]
>    options.services.dendrite = {
>      enable = lib.mkEnableOption (lib.mdDoc "matrix.org dendrite");
> +    package = lib.mkOption {
> +      type = lib.types.package;
> +      default = pkgs.dendrite;
> +      defaultText = lib.literalExpression "pkgs.dendrite";
> +      description = lib.mdDoc "Which Dendrite package to use.";
> +    };

This adds the option but it isn't referenced in the `ExecStart` below.
