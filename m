From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv/cross-compilation: convert to markdown
Date: Sat, 05 Dec 2020 07:51:43 +0000
Message-ID: <105364.rc536538611@nixpkgs.nixlore.dev>
In-Reply-To: <105364.rc536521131@nixpkgs.nixlore.dev>
References: <105364@nixpkgs.nixlore.dev> <105364.rc536521131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105364#discussion_r536538611
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
> @@ -0,0 +1,185 @@
> [...]
> +```ShellSession
> +$ nix-build '<nixpkgs>' --arg crossSystem '(import <nixpkgs/lib>).systems.examples.fooBarBaz' -A whatever
> +```
> +
> +
> +> **Note**: Eventually we would like to make these platform examples an unnecessary convenience so that
> +>
> +>     $ nix-build '<nixpkgs>' --arg crossSystem '{ config = "<arch>-<os>-<vendor>-<abi>"; }' -A whatever

I think the syntax would have to be

```markdown
> **Note**: foo
>
> ```
> $ bar
> ```
```

But it looks like it still adds spaces:

https://babelmark.github.io/?text=%3E+**Note**%3A+foo%0A%3E%0A%3E+%60%60%60%0A%3E+%24+bar%0A%3E+%60%60%60

(or maybe it is a babelmark quirk, since the spaces are only shown in the rendered HTML, not in the generated HTML code :woman_shrugging:)

Or you can wait for proper admonition support from the GNOME PR:

~~~markdown
::: note
foo

```
$ bar
```
:::
~~~
