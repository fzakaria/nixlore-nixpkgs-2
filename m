From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Introduce `types.raw` and `types.unconditional`
Date: Thu, 28 Oct 2021 11:42:14 +0000
Message-ID: <132448.rc738304852@nixpkgs.nixlore.dev>
In-Reply-To: <132448.patch.070b8d9c0354@nixpkgs.nixlore.dev>
References: <132448@nixpkgs.nixlore.dev> <132448.patch.070b8d9c0354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132448#discussion_r738304852
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -201,6 +210,16 @@ Value types are types that take a value parameter.
> [...]
> 
> +`types.unconditional` *`t`*
> +
> +:   The same as *`t`*, but without full support for conditional definitions
> +    using `lib.mkIf <cond>`. This has the advantage that when used as the
> +    element type in `types.attrsOf` and `types.listOf`, the attribute keys and
> +    the list length respectively can be known without evaluating each
> +    individual attribute/list value strictly, making these structures lazy.

```suggestion
    element type in `types.attrsOf` and `types.listOf`, the attribute keys and
    the list length respectively can be known without evaluating each
    individual attribute/list value, keeping these structures lazy.
    For instance, this prevents a case of infinite recursion by allowing elements
    in an attribute set to reference other elements of the same attribute set
    via the `config` module argument.
```

strictly -> no evaluation at all.
making lazy -> keeping lazy
add example use case

I decided not to define spine laziness here, although that could be a useful term.
