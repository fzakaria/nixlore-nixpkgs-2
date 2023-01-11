From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.attrsets: Add genAttrs'
Date: Wed, 11 Jan 2023 12:34:45 +0000
Message-ID: <209376.rc1066939553@nixpkgs.nixlore.dev>
In-Reply-To: <209376.rc1065833584@nixpkgs.nixlore.dev>
References: <209376@nixpkgs.nixlore.dev> <209376.rc1065833584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209376#discussion_r1066939553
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

Should `mapAttrsToList` only work on values instead? With the preexisting built-in `mapAttrs` function working on only the values, we had to add a `mapAttrs'`.

The `mapAttrsToList` function works on both the name and the value, but to be a fair extension of the Nix builtins lib, shouldn't it be an extension of `mapAttrs`, not `mapAttrs'`?

If that was a workaround for a limited function, why does `genAttrs` then only work on attribute values? 

I was trying to take the middle-ground approach that would be the more flexible option given the existing implementations, though I personally believe either `builtins.mapAttrs` should effectively be `lib.mapAttrs'`, or `lib.mapAttrsToList` should likewise have two versions. Though I'm inclined towards the former myself as a more logical and permanent solution, the latter would be far easier to implement as it is all within this same project and doesn't couple itself to a very latest version of Nix with a weird breaking API change (though I guess that would get us to 3.0 :eyes:).

Should I then split `mapAttrsToList` into two functions here, forcing a breaking lib function change, or would that be better suited added as some kind of "TODO" for a Nixpkgs release?
