From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: clean up defaults and examples
Date: Sat, 09 Oct 2021 12:42:41 +0000
Message-ID: <136909.rc725483095@nixpkgs.nixlore.dev>
In-Reply-To: <136909.rc725330021@nixpkgs.nixlore.dev>
References: <136909@nixpkgs.nixlore.dev> <136909.rc725330021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136909#discussion_r725483095
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -212,11 +212,25 @@ rec {
> [...]
> +     other values or packages.
>    */
> -  literalExample = text: { _type = "literalExample"; inherit text; };
> +  literalExpression = text:
> +    if ! isString text then throw "literalExpression expects a string."
> +    else { _type = "literalExpression"; inherit text; };
> +
> +  literalExample = lib.warn "literalExample is deprecated, use literalExpression instead, or use literalDocBook for a non-Nix description." literalExpression;

> effectively give you an unexpected high prio task to resolve this.

I did not see it that way, because a warning is not an error, but I understand that you have to deal with it somehow.

The flip side is that if we do remove the warning, new PRs in Nixpkgs will regress to the old habit. How do we prevent that?

While it's not your ideal solution, this should help a bit: https://github.com/NixOS/nixpkgs/pull/141099
