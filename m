From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Mon, 17 Apr 2023 17:37:00 +0000
Message-ID: <197547.rc1169068275@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1158933702@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1158933702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1169068275
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -451,6 +476,7 @@ rec {
>            imports = m.imports or [];
>            options = m.options or {};
>            config = addFreeformType (addMeta (m.config or {}));
> +          class = m.class or null;

> just like `meta`

`meta` (and the deprecated `require`) are the only examples of attributes only available in non-shorthand syntax. And `meta` is only that way because [originally](https://github.com/NixOS/nixpkgs/pull/15025) it was `config.meta`.

At least one problem with supporting attributes only in non-shorthand syntax is that it has a poor error messages:

```nix
error: The option `class' does not exist
```

Because of this I'd still prefer `_class`, but then make it work in both syntaxes
