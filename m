From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Fri, 28 May 2021 12:22:47 +0000
Message-ID: <124435.rc641506418@nixpkgs.nixlore.dev>
In-Reply-To: <124435.patch.2aeea08ccb44@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.patch.2aeea08ccb44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r641506418
X-GitHub-Login: piegamesde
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

Why allow `null`? https://gitlab.com/famedly/conduit/-/blob/master/conduit-example.toml#L11-12

You could then also get rid of the not null assertion further down.
