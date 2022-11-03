From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Describe list arguments to submodule
Date: Thu, 03 Nov 2022 01:46:17 +0000
Message-ID: <199281.rc1012433554@nixpkgs.nixlore.dev>
In-Reply-To: <199281.patch.11f728668f5a@nixpkgs.nixlore.dev>
References: <199281@nixpkgs.nixlore.dev> <199281.patch.11f728668f5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199281#discussion_r1012433554
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -200,9 +200,11 @@ Submodules are detailed in [Submodule](#section-option-types-submodule).
> [...]
> -    returning an attribute set, or a path to a file containing such a
> -    value. Submodules are used in composed types to create modular
> -    options. This is equivalent to
> +    returning an attribute set, a list of attribute sets, or a path to a
> +    file containing such a value. When the argument is a list, it is
> +    equivalent to the argument being a set with the argument as the value
> +    of the `imports` attribute. Submodules are used in composed types to
> +    create modular options. This is equivalent to

I think this entire paragraph warrants a rewrite, here's my suggestion:

> `types.submodule` *`module`*: A nested module evaluation, containing its own set of options. `module` can either be a single module (in the form of an attribute set, a function, or a path), or a list of modules (which then gets processed just like a list of `imports`). Submodules can be used in composed types to create modular options. This type is equivalent to
