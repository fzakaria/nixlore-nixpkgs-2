From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: re-enable `nixpkgs` option
Date: Fri, 25 Sep 2020 13:33:09 +0000
Message-ID: <98655.rc494990226@nixpkgs.nixlore.dev>
In-Reply-To: <98655.rc494985178@nixpkgs.nixlore.dev>
References: <98655@nixpkgs.nixlore.dev> <98655.rc494985178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98655#discussion_r494990226
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -528,10 +529,12 @@ in
>  
>              pkgs = mkOption {
>                type = types.nullOr types.attrs;
> -              default = null;
> -              example = literalExample "pkgs";
> +              default = pkgs;

To quote myself:
> The default behavior (including its performance benefits by re-using pkgs) is unchanged.

You may have misread this change, for the reason that the current version of `nixos-containers.nix` is a bit flawed:
The values `null` and `pkgs` for `containers.pkgs` are equivalent; the extra allowed value `null` is completely redundant. It is with this PR that `null` unlocks special behavior (namely container-configured pkgs).
