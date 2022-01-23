From: "ean" <ean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/locate Add support for plocate
Date: Sun, 23 Jan 2022 10:30:38 +0000
Message-ID: <156185.rc790256647@nixpkgs.nixlore.dev>
In-Reply-To: <156185.rc790210971@nixpkgs.nixlore.dev>
References: <156185@nixpkgs.nixlore.dev> <156185.rc790210971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156185#discussion_r790256647
X-GitHub-Login: ean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
> @@ -244,10 +247,10 @@ in {
> [...]
> +              ${optionalString (cfg.localuser != null && ! isMorPLocate) "--localuser=${cfg.localuser}"} \
>                --output=${toString cfg.output} ${concatStringsSep " " cfg.extraFlags}
>            '';
> -        environment = optionalAttrs (!isMLocate) {
> +        environment = optionalAttrs (!isMorPLocate) {
>            PRUNEFS = concatStringsSep " " cfg.pruneFS;
>            PRUNEPATHS = concatStringsSep " " cfg.prunePaths;
>            PRUNENAMES = concatStringsSep " " cfg.pruneNames;

Done. I have also fixed all the cases where I did not properly merge the `mkIf` expressions.
