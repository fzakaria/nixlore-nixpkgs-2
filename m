From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undervolt: expose power limits as Nixopts
Date: Thu, 22 Oct 2020 22:30:15 +0000
Message-ID: <95011.rc510494428@nixpkgs.nixlore.dev>
In-Reply-To: <95011.patch.eb4e67505fdf@nixpkgs.nixlore.dev>
References: <95011@nixpkgs.nixlore.dev> <95011.patch.eb4e67505fdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95011#discussion_r510494428
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
> @@ -104,6 +112,40 @@ in
> [...]
> +      type = with types; nullOr int;
> +      default = null;
> +      description = ''
> +        The P2 Power Limit in Watts.
> +        Both limit and window must be set.
> +      '';
> +    };
> +    p2.window = mkOption {

just a thought, but we might be able to use a submodule type to deduplicate the `window` and `limit` type definitions. But that might be overly abstracted, so I'll leave it up to you / other reviewers
