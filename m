From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Mon, 02 Oct 2023 21:45:42 +0000
Message-ID: <254405.rc1343196323@nixpkgs.nixlore.dev>
In-Reply-To: <254405.rc1342413649@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev> <254405.rc1342413649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#discussion_r1343196323
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -324,74 +324,131 @@ in
> [...]
> +
> +      setFlakeRegistry = mkOption {
> +        type = types.bool;
> +
> +        default = false;
> +
> +        description = mdDoc ''
> +          Whether to set nixpkgs in the local flake registry and disable the

Apparently I misunderstood what you wrote because it was 2am. This option doesn't require `/etc/nix/inputs/nixpkgs` to exist, and is completely independent of the other option.
