From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: call toString within hasInfix
Date: Sun, 24 Apr 2022 13:10:06 +0000
Message-ID: <170090.rc857124214@nixpkgs.nixlore.dev>
In-Reply-To: <170090.rc857123355@nixpkgs.nixlore.dev>
References: <170090@nixpkgs.nixlore.dev> <170090.rc857123355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170090#discussion_r857124214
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

... which is probably not broad enough because `__toString` exists. :facepalm: 
```suggestion
    let content' =
      if builtins.isPath content || isDerivation content || content ? __toString
      then toString content
      else content;
    in
      builtins.match ".*${escapeRegex infix}.*" content' != null;
```
