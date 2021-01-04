From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imv: 4.1.0 -> 4.2.0
Date: Mon, 04 Jan 2021 23:02:37 +0000
Message-ID: <108309.rc551619621@nixpkgs.nixlore.dev>
In-Reply-To: <108309.patch.4f927ee34182@nixpkgs.nixlore.dev>
References: <108309@nixpkgs.nixlore.dev> <108309.patch.4f927ee34182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108309#discussion_r551619621
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imv/default.nix b/pkgs/applications/graphics/imv/default.nix
> @@ -1,61 +1,110 @@
> [...]
> +    (builtins.attrNames backends);
> +in
> +
> +# check that given window system is valid
> +assert lib.assertOneOf "withWindowSystem" withWindowSystem
> +  (builtins.attrNames windowSystems);
> +# check that every given backend is valid
> +assert builtins.foldl' lib.and true (builtins.map

You can simplify this using the `all` function:
```
builtins.all 
  (b: lib.assertOneOf "each backed" b withBackends)
  (builtins.attrNames backends)
```
