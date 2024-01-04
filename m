From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Thu, 04 Jan 2024 08:13:24 +0000
Message-ID: <254405.rc1441454024@nixpkgs.nixlore.dev>
In-Reply-To: <254405@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#discussion_r1441454024
X-GitHub-Login: r-vdp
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

I've been using `nix.nixPath = [ "nixpkgs=flake:nixpkgs" ]` for a while now, which makes the old CLI look up nixpkgs in the flake registry (since nix 2.13). And then I pin nixpkgs in the flake registry in the same way as you do here.

This avoids needing to create the additional symlink in the top-level derivation. I am not aware of any downsides.
