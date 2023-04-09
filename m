From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bootspec: adopt the merged RFC-0125
Date: Sun, 09 Apr 2023 00:31:50 +0000
Message-ID: <224489.rc1161174123@nixpkgs.nixlore.dev>
In-Reply-To: <224489.rc1157316824@nixpkgs.nixlore.dev>
References: <224489@nixpkgs.nixlore.dev> <224489.rc1157316824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224489#discussion_r1161174123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
> @@ -79,9 +75,18 @@ let
>  in
>  {
>    options.boot.bootspec = {
> -    enable = lib.mkEnableOption (lib.mdDoc "Enable generation of RFC-0125 bootspec in $system/bootspec, e.g. /run/current-system/bootspec");
> +    enable = lib.mkEnableOption (lib.mdDoc "the generation of RFC-0125 bootspec in $system/boot.json, e.g. /run/current-system/boot.json")
> +      // { default = true; };
> +    enableValidation = lib.mkEnableOption (
> +      lib.mdDoc ''the validation of bootspec documents for each build.

If the files do not follow the specification, does that mean boot could be broken? If so I think it is rather desirable to have go in the chain.
