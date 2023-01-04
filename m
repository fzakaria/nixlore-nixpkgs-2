From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: make `either` expose submodules
Date: Wed, 04 Jan 2023 17:04:24 +0000
Message-ID: <208227.rc1061700280@nixpkgs.nixlore.dev>
In-Reply-To: <208227.rc1058932659@nixpkgs.nixlore.dev>
References: <208227@nixpkgs.nixlore.dev> <208227.rc1058932659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208227#discussion_r1061700280
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -337,6 +337,16 @@ Composed types are types that take a type as parameter. `listOf
> [...]
> +:   A recursively defined type based on the fixed point of `f`.
> +    As an example, you could define the type of boolean [rose trees](https://en.wikipedia.org/wiki/Rose_tree)
> +    as `with types; recursive (t: either bool (listOf t))`. If you used
> +    `lib.fix` instead of `recursive`, you would run into infinite recursions
> +    as the module system tries to determine the description and suboptions of this type.
> +
> +    This is useful for defining recursive formats such as JSON.
> +

I do like @roberth's proposal with `attrsOf` better. I also think we can have a paragraph just explaining what that then means. Like how `"x"`, `{ a = "x"; }`, `{ a.b = "x"; c = "x"; }` are then all accepted.

@roberth Yeah I also don't see why we'd want `types.json`, I haven't seen the need for `.type` without also `.generator`
