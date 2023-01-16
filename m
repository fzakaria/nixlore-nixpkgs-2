From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.attrsets: Add genAttrs'
Date: Mon, 16 Jan 2023 00:09:03 +0000
Message-ID: <209376.rc1070720069@nixpkgs.nixlore.dev>
In-Reply-To: <209376.rc1065833584@nixpkgs.nixlore.dev>
References: <209376@nixpkgs.nixlore.dev> <209376.rc1065833584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209376#discussion_r1070720069
X-GitHub-Login: cyntheticfox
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

I can see the reasoning in your replies @roberth, though I can't say I agree with the underlying assumption that developer usability and approachability is intertwined with experienced readability, or that there is one objectively sufficient one-size-fits-all implementation. I do see though that this is getting a little out-of-hand, and isn't as compatible with the existing nixpkgs library as I thought, so I might either simply add it to mine or factor out into my own library repository.

If this sounds amenable, I'll close the pull request or you can, at your discretion.
