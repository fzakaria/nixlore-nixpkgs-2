From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add: lib.foldlAttrs
Date: Tue, 28 Feb 2023 12:38:44 +0000
Message-ID: <218776.rc1120002009@nixpkgs.nixlore.dev>
In-Reply-To: <218776.patch.15a8d05ba592@nixpkgs.nixlore.dev>
References: <218776@nixpkgs.nixlore.dev> <218776.patch.15a8d05ba592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218776#discussion_r1120002009
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -333,6 +333,39 @@ rec {
> [...]
> +    Iterates over every nameValuePair in the given AttrSet.
> +    The result can be appended to `acc` which gets finally returned.
> +    Example
> +      reduceAttrs
> +      (acc: {name, value}:
> +        acc // {
> +          sum = acc.sum or 0 + value;
> +          names = acc.names or [] ++ [name];

`++` is `O(n)`, which in this context produces `O(n²)` behavior. Not great, although I think we could perhaps optimize the interpreter to detect chains of list concatenation thunks and process them efficiently. Would have to get back on this.
