From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreaction: init at 4.2.0
Date: Thu, 22 Jul 2021 08:32:35 +0000
Message-ID: <131024.rc674600661@nixpkgs.nixlore.dev>
In-Reply-To: <131024.patch.8229cab5fd6e@nixpkgs.nixlore.dev>
References: <131024@nixpkgs.nixlore.dev> <131024.patch.8229cab5fd6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131024#discussion_r674600661
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/coreaction/default.nix b/pkgs/applications/misc/coreaction/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    sha256 = "sha256-5qEZNLvbgLoAOXij0wXoVw2iyvytsYZikSJDm6F6ddc=";
> +  };
> +
> +  patches = [
> +    ## Fix Plugin Error: "The shared library was not found." "libbatery.so"
> +    (fetchpatch {
> +      url = "https://gitlab.com/cubocore/coreapps/coreaction/-/commit/1d1307363614a117978723eaad2332e6e8c05b28.patch";
> +      sha256 = "0rs8j54d5zf0m6iwsdfmxqakv63dyb4mfbwl9ghk85ffq95fnsn9";

I'm getting a different hash here. EDIT: And OfBorg does too.
```
hash mismatch in fixed-output derivation '/nix/store/swiyi93ffa12k5hw1xraby6pq7hvs2ma-1d1307363614a117978723eaad2332e6e8c05b28.patch':
  wanted: sha256:0rs8j54d5zf0m6iwsdfmxqakv63dyb4mfbwl9ghk85ffq95fnsn9
  got:    sha256:039x19rsm23l9vxd5mnbl6gvc3is0igahf47kv54v6apz2q72l3f
```
