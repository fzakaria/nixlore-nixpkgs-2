From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Tue, 11 Apr 2023 11:14:03 +0000
Message-ID: <206179.rc1162661353@nixpkgs.nixlore.dev>
In-Reply-To: <206179.patch.70cf02924e65@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev> <206179.patch.70cf02924e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1162661353
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -303,6 +285,46 @@ in
> [...]
> +                default = "http";
> +                description = lib.mdDoc ''Listen protocol. `+unix` means "over unix", not "in addition to."'';
> +              };
> +
> +              HTTP_ADDR = mkOption {
> +                type = types.either types.str types.path;
> +                default = if lib.hasSuffix "+unix" cfg.settings.server.PROTOCOL then "/run/gitea/gitea.sock" else "0.0.0.0";
> +                defaultText = literalExpression ''"0.0.0.0"'';

Shouldn't this include the condition?
