From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add: lib.foldlAttrs
Date: Tue, 28 Feb 2023 12:41:34 +0000
Message-ID: <218776.rc1120004964@nixpkgs.nixlore.dev>
In-Reply-To: <218776.patch.15a8d05ba592@nixpkgs.nixlore.dev>
References: <218776@nixpkgs.nixlore.dev> <218776.patch.15a8d05ba592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218776#discussion_r1120004964
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -333,6 +333,39 @@ rec {
> [...]
> +      reduceAttrs
> +      (acc: {name, value}:
> +        acc // {
> +          sum = acc.sum or 0 + value;
> +          names = acc.names or [] ++ [name];
> +          };
> +      )
> +      {}

Why not pass the defaults here? You can avoid the `//` and select `or` in the function that way.

```suggestion
      { sum = 0; names = []; }
```

Then your callback becomes:

```
{ sum, names }: name: value: {
  sum = sum + value;
  names = names ++ [name];
}
```
