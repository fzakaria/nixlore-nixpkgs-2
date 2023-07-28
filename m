From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.customisation: add uncurried form of makeScopeWithSplicing
Date: Fri, 28 Jul 2023 21:28:33 +0000
Message-ID: <245957.rc1278098189@nixpkgs.nixlore.dev>
In-Reply-To: <245957.patch.a1fdbae706c8@nixpkgs.nixlore.dev>
References: <245957@nixpkgs.nixlore.dev> <245957.patch.a1fdbae706c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245957#discussion_r1278098189
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -144,9 +144,9 @@ in
>    newScope = extra: lib.callPackageWith (splicedPackagesWithXorg // extra);
>  
>    # prefill 2 fields of the function for convenience
> -  makeScopeWithSplicing = lib.makeScopeWithSplicing splicePackages pkgs.newScope;
> +  makeScopeWithSplicing' = lib.makeScopeWithSplicing' { inherit splicePackages; inherit (pkgs) newScope; };

I guess we would need to keep the non '...
