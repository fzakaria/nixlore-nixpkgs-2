From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: Make all nixosSystems overridable
Date: Wed, 28 Oct 2020 11:09:21 +0000
Message-ID: <101475.rc513358638@nixpkgs.nixlore.dev>
In-Reply-To: <101475.rc512349231@nixpkgs.nixlore.dev>
References: <101475@nixpkgs.nixlore.dev> <101475.rc512349231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101475#discussion_r513358638
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -25,7 +25,7 @@
>      in
>      {
>        lib = lib.extend (final: prev: {
> -        nixosSystem = { modules, ... } @ args:
> +        nixosSystem = final.makeOverridable ({ modules, ... } @ args:

I don't feel comfortable arguing for why flake.nix looks like it does, but my guess it'll be put elsewhere when flakes are the standard
