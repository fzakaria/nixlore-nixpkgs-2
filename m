From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: call toString within hasInfix
Date: Sun, 24 Apr 2022 13:02:52 +0000
Message-ID: <170090.rc857123355@nixpkgs.nixlore.dev>
In-Reply-To: <170090.patch.e888c2133fb7@nixpkgs.nixlore.dev>
References: <170090@nixpkgs.nixlore.dev> <170090.patch.e888c2133fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170090#discussion_r857123355
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -253,7 +253,7 @@ rec {
>        => false
>    */
>    hasInfix = infix: content:
> -    builtins.match ".*${escapeRegex infix}.*" content != null;
> +    builtins.match ".*${escapeRegex infix}.*" (toString content) != null;

that's probably a bit broad since toString will take just about anything. how about
```suggestion
    builtins.match ".*${escapeRegex infix}.*" (if builtins.isPath content || isDerivation content then toString content else content) != null;
```
