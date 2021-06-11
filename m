From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Fri, 11 Jun 2021 16:39:31 +0000
Message-ID: <113661.rc650126169@nixpkgs.nixlore.dev>
In-Reply-To: <113661.rc649897875@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev> <113661.rc649897875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#discussion_r650126169
X-GitHub-Login: CohenCyril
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

@sternenseemann  Don't you like the fact that when some `x` is not a function it gets converted automatically to `equal x`? This looks harmless to me as it would not make sense to compare two functions, and it allows to combine both styles within `cases` (as in `{cases = [somePred x]; ...}` where `somePred` is really a predicate and `x` is not), which I think is a common usecase. Moreover it also frees `cond` for boolean conditions in order to subsume `switchIf`. I like your `oneof` suggestion and would also add `allof` for the sake of dualization.

Indeed `switch` is not flipable conveniently via `flip`... maybe we could have `switchFun = cs: dft: x: switch x cs dflt`?
