From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Fri, 11 Jun 2021 11:07:56 +0000
Message-ID: <113661.rc649892325@nixpkgs.nixlore.dev>
In-Reply-To: <113661.patch.5a01a2019d00@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev> <113661.patch.5a01a2019d00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#discussion_r649892325
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -200,6 +200,46 @@ rec {
> [...]
> +       => [ [ "y" ] "x" [ "z" "t" ] ]
> +     - splitList (x: false) l == [ l ]
> +     - splitList (x: x < 2) [ 2 1 3 4 0 1 3 1 ]
> +       => [ [ 2 ] 1 [ 3 4 ] 0 [ ] 1 [ 3 ] 1 [ ] ]
> +
> +  */
> +  splitList = pred: l:
> +    let loop = (vv: v: l: if l == [] then vv ++ [v]

The parentheses should be unnecessary here.
