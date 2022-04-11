From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/strings: optimise hasInfix function
Date: Mon, 11 Apr 2022 07:32:42 +0000
Message-ID: <168175.rc847025368@nixpkgs.nixlore.dev>
In-Reply-To: <168175.patch.38e0a5f551a4@nixpkgs.nixlore.dev>
References: <168175@nixpkgs.nixlore.dev> <168175.patch.38e0a5f551a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168175#discussion_r847025368
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -252,11 +252,9 @@ rec {
> [...]
> -  hasInfix = infix: content:
> -    let
> -      drop = x: substring 1 (stringLength x) x;
> -    in hasPrefix infix content
> -      || content != "" && hasInfix infix (drop content);
> +  hasInfix = infix:
> +    let matchInfix = builtins.match ".*${escapeRegex infix}.*";
> +    in content: matchInfix content != null;

```suggestion
  hasInfix = infix: content:
    builtins.match ".*${escapeRegex infix}.*" content != null;
```
the let introduces an extra env and thunk that can be elided as well
