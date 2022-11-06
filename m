From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Describe list arguments to submodule
Date: Sun, 06 Nov 2022 10:59:15 +0000
Message-ID: <199281.rc1014808684@nixpkgs.nixlore.dev>
In-Reply-To: <199281.rc1014807899@nixpkgs.nixlore.dev>
References: <199281@nixpkgs.nixlore.dev> <199281.rc1014807899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199281#discussion_r1014808684
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -197,13 +197,16 @@ merging is handled.
> [...]
> +:   A nested module evaluation, containing its own set of options.
> +    `module` can either be a single module (in the form of an attribute
> +    set, a function, or a path), or as a list of modules (which then
> +    gets processed just like a list assigned to `imports`). This type is
> +    equivalent to
>      `types.submoduleWith { modules = toList o; shorthandOnlyDefinesConfig = true; }`.
> +    Submodules can be used in composed types to create multiple
> +    occurrences of the submodule.

Suggestion:

> Submodules are useful in composed types, e.g. `attrsOf (submodule ...)`.

"Multiple occurrences" and "modular options" are vague, a code sample clearly communicates the purpose here.
