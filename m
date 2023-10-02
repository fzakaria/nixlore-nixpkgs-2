From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Mon, 02 Oct 2023 08:32:59 +0000
Message-ID: <254405.rc1342413649@nixpkgs.nixlore.dev>
In-Reply-To: <254405.r1652313758@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev> <254405.r1652313758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#discussion_r1342413649
X-GitHub-Login: IreneKnapp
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

Similarly, I assume this points to the derivation nixos is built out of, but find some precise way to say that. Also specify explicitly whether this option relies on the /etc/nix/inputs/nixpkgs symlink to exist or not.

Also, it's called the system registry not the local registry. Since that term is vague and confusing and doesn't help a user to understand why they'd want this option turned on, by all means keep the present wording about "local" as well, but do use it in conjunction with the official name.
