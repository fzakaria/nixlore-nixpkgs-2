From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Fri, 11 Jun 2021 23:28:31 +0000
Message-ID: <113661.rc650308932@nixpkgs.nixlore.dev>
In-Reply-To: <113661.rc649897875@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev> <113661.rc649897875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#discussion_r650308932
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

Yeah, the “magic” is pretty cool, but I'm also a bit cautious in this regard. There is always the danger of for example a function that is partially applied by accident triggering the magic although you didn't want to — resulting in a weird and hard to debug eval error.

Not sure what the best call is here.
