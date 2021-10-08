From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: clean up defaults and examples
Date: Fri, 08 Oct 2021 22:28:03 +0000
Message-ID: <136909.rc725337525@nixpkgs.nixlore.dev>
In-Reply-To: <136909.rc725330021@nixpkgs.nixlore.dev>
References: <136909@nixpkgs.nixlore.dev> <136909.rc725330021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136909#discussion_r725337525
X-GitHub-Login: rycee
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

Just to clarify, overall I think this change is very nice and makes things quite a bit more clear. My concern is limited to the tricky upgrade path for 3rd party projects.
