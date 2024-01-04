From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Thu, 04 Jan 2024 08:15:17 +0000
Message-ID: <254405.rc1441455420@nixpkgs.nixlore.dev>
In-Reply-To: <254405.rc1441454024@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev> <254405.rc1441454024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#discussion_r1441455420
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -324,74 +324,147 @@ in
> [...]
> +          '';
> +        }
> +      ];
> +    }
> +    (mkIf (cfg.flake.source != null) (mkMerge [
> +      (mkIf cfg.flake.setNixPath {
> +        system.inputs.nixpkgs = mkDefault cfg.flake.source;
> +        nix.nixPath = mkDefault [ "nixpkgs=/run/current-system/inputs/nixpkgs" ];

One downside is ease of inspection but honestly this is a really nice approach. I'll probably use it when I do a little rewriting of this one later once the lib changes are reviewed.
