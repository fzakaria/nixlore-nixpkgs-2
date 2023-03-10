From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add: lib.foldlAttrs
Date: Fri, 10 Mar 2023 20:53:46 +0000
Message-ID: <218776.rc1132883535@nixpkgs.nixlore.dev>
In-Reply-To: <218776.rc1132883011@nixpkgs.nixlore.dev>
References: <218776@nixpkgs.nixlore.dev> <218776.rc1132883011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218776#discussion_r1132883535
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -333,6 +333,66 @@ rec {
> [...]
> +        (acc: _: v: acc * 10 + v)
> +        1
> +        { z = 1; a = 2; };
> +      ->
> +        121
> +
> +    Type:
> +      foldlAttrs :: ( a -> String -> Any } -> a ) -> a -> { Any } -> a

or

```suggestion
      foldlAttrs :: ( a -> String -> b -> a ) -> a -> AttrsOf b -> a
```
