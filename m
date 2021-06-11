From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Fri, 11 Jun 2021 11:18:08 +0000
Message-ID: <113661.rc649897875@nixpkgs.nixlore.dev>
In-Reply-To: <113661.patch.14e3a39c6667@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev> <113661.patch.14e3a39c6667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#discussion_r649897875
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/switchs.nix b/lib/switchs.nix
> @@ -0,0 +1,75 @@
> [...]
> +           { case  = l: fold add 0 l > 42; out = "sum over 42"; }
> +           { case  = [ 0 1 ];              out = "zero, one"; }
> +         ] "weird"; in
> +       [ (test 1 8) (test 40 3) (test 0 1) (test 42 42) (test 1 0)]
> +       ```
> +      => `[ "small, 8" "sum over 42" "zero, one" "weird" "weird" ]`
> +  */
> +  switch = var: clauses: default: with preds; let

I think we should only have `switch`, but the magic should be explicit by checking which of those attributes the case attribute set has:

* `cond`: Is a predicate `gets converted to `all (equal true) (zipListsWith equal cl.conds var)`
* `conds`: 
* `case`: gets converted to `equal x`
* `cases`: gets converted to `all (equal true) (zipListsWith equal cl.cases var)`

Some additional ideas:

* There should be a version of `switch` with `var` as its last argument, so it can be curried easily.
* Having a type of condition for boolean expressions would also be nice (maybe named `cond` and the current renamed to `pred`?), so expressions like `!lib.inNixShell` could be incooperated nicely.
* `oneof`: which would be roughly `builtins.any (equal true) (builtins.map (equal x) cl.oneof)` could be nice

Edit: Fixed my `cases` example, added `conds`.
