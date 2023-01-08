From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.attrsets: Add genAttrs'
Date: Sun, 08 Jan 2023 21:22:28 +0000
Message-ID: <209376.rc1064204293@nixpkgs.nixlore.dev>
In-Reply-To: <209376.patch.195c0a418fbc@nixpkgs.nixlore.dev>
References: <209376@nixpkgs.nixlore.dev> <209376.patch.195c0a418fbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209376#discussion_r1064204293
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -534,23 +534,42 @@ rec {
> [...]
> -       genAttrs [ "foo" "bar" ] (name: "x_" + name)
> -       => { foo = "x_foo"; bar = "x_bar"; }
> +       mapListToAttrs [ "foo" "bar" ] (name: "x_" + name)
> +       => { bar = "x_bar"; foo = "x_foo"; }
>  
>       Type:
> -       genAttrs :: [ String ] -> (String -> Any) -> AttrSet
> +       mapListToAttrs :: [String] -> (String -> Any) -> AttrSet

None of this documentation takes into account the flipped order.
