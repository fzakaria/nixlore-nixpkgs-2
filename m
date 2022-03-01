From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Throw an error for options without a type
Date: Tue, 01 Mar 2022 18:15:19 +0000
Message-ID: <162271.rc817025752@nixpkgs.nixlore.dev>
In-Reply-To: <162271.rc816651677@nixpkgs.nixlore.dev>
References: <162271@nixpkgs.nixlore.dev> <162271.rc816651677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162271#discussion_r817025752
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-declarations.section.md b/nixos/doc/manual/development/option-declarations.section.md
> @@ -27,9 +27,10 @@ The function `mkOption` accepts the following arguments.
> [...]
>  
> -:   The type of the option (see [](#sec-option-types)). It may be
> -    omitted, but that's not advisable since it may lead to errors that
> -    are hard to diagnose.
> +:   The type of the option (see [](#sec-option-types)). This
> +    argument is mandatory for nixpkgs modules. Setting this is highly
> +    recommended for the sake of documentation and type checking. In case it is
> +    not set, a fallback type with unspecified behavior is used.

I chose this wording because the current default type, `types.unspecified`, uses a merge function that's really not safe and fairly arbitrary:

- Booleans are merged using `or`: `true` + `false` -> `true`
- Lists and strings are just concatenated together, which can be unsafe and makes the result depend on module order. Also relates to the [deprecation of `types.string`](https://github.com/NixOS/nixpkgs/pull/66346)
- Attribute sets are merged using `lib.mergeAttrs`, which overrides properties depending on module order
- Nested `mkIf`'s, `mkMerge`'s and co. are not taken into account.

Not only does this align with the type name, but this behavior really wasn't ever specified to behave in this way, thus unspecified. This is also reflected in how `types.unspecified` is undocumented. I believe originally it was only meant to be used internally to signify an unspecified type.

In the future I believe we should make [`types.anything`](https://github.com/NixOS/nixpkgs/pull/97119) be the default type instead, which is a similarly generic type but without any of the above flaws. By saying the type is unspecified we leave the possibility open for changing it in the future without breaking people's expectations. If we do the switch to `types.anything` we can update this documentation to be more specific and strict.
