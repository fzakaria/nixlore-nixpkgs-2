From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: clean up defaults and examples
Date: Fri, 08 Oct 2021 22:19:10 +0000
Message-ID: <136909.rc725330021@nixpkgs.nixlore.dev>
In-Reply-To: <136909.patch.52a2e4136e27@nixpkgs.nixlore.dev>
References: <136909@nixpkgs.nixlore.dev> <136909.patch.52a2e4136e27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136909#discussion_r725330021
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

Could we please have

```
literalExample = literalExpression;
```

for one release cycle before starting to send warnings to everybody. Merging this as-is will give non-NixOS projects that use the module system a hard time. Especially if you are not in full control over deployment over both the project and Nixpkgs, since if they out of sync your end users will be shown this warning and effectively give you an unexpected high prio task to resolve this.
