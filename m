From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Mon, 10 Oct 2022 19:13:54 +0000
Message-ID: <194207.rc991577107@nixpkgs.nixlore.dev>
In-Reply-To: <194207.rc991152912@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev> <194207.rc991152912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207#discussion_r991577107
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -16,6 +16,18 @@ let
> [...]
> +      (foldl'
> +        (final: override: pkgs:
> +          let
> +            final' = final pkgs;
> +          in final' // (override.value (pkgs // final')))
> +        (const {}));
> +  };
> +

Those are for overlays (2-arg) where as these only take the `self` argument, no `super`. Seems like that can be fixed with a `map const` to ignore `super`.
I thought a simple reimplementation would be easy to understand, but piggybacking on overlays seems ok.
