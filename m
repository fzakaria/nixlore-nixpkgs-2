From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Wed, 02 Jun 2021 17:00:55 +0000
Message-ID: <124435.rc644157973@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc641506418@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc641506418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r644157973
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
> @@ -0,0 +1,233 @@
> [...]
> +      };
> +
> +      settings = mkOption {
> +        type = types.submodule {
> +          freeformType = format.type;
> +          options = {
> +            global.server_name = mkOption {
> +              type = types.nullOr types.str;

So should I just not assert anything and let nix fail normally when `server_name` isn't set?
