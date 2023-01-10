From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.attrsets: Add genAttrs'
Date: Tue, 10 Jan 2023 14:13:22 +0000
Message-ID: <209376.rc1065833584@nixpkgs.nixlore.dev>
In-Reply-To: <209376.patch.195c0a418fbc@nixpkgs.nixlore.dev>
References: <209376@nixpkgs.nixlore.dev> <209376.patch.195c0a418fbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209376#discussion_r1065833584
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -534,23 +534,53 @@ rec {
> [...]
>      in recurse [] set;
>  
> +  /* Generate an attribute set by mapping a function over a list of
> +     attribute names.
> +
> +     Example:
> +       mapListToAttrs (name: "x_" + name) [ "foo" "bar" ]
> +       => { bar = "x_bar"; foo = "x_foo"; }

`mapAttrsToList` should expectedly be the inverse of `mapListToAttrs`, but that's not the case here
