From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] DocBook -> CommonMark
Date: Wed, 16 Dec 2020 21:29:31 +0000
Message-ID: <106845.rc544636266@nixpkgs.nixlore.dev>
In-Reply-To: <106845.rc544511048@nixpkgs.nixlore.dev>
References: <106845@nixpkgs.nixlore.dev> <106845.rc544511048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106845#discussion_r544636266
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.chapter.md b/doc/builders/trivial-builders.chapter.md
> @@ -0,0 +1,52 @@
> [...]
> +
> +This works just like `runCommand`. The only difference is that it also provides a C compiler in `buildCommand`'s environment. To minimize your dependencies, you should only use this if you are sure you will need a C compiler as part of running your command.
> +
> +## `runCommandLocal` {#trivial-builder-runCommandLocal}
> +
> +Variant of `runCommand` that forces the derivation to be built locally, it is not substituted. This is intended for very cheap commands (<1s execution time). It saves on the network roundrip and can speed up a build.
> +
> +    ::: {#special .note}

In Markdown extensions, attribute `#foo` is synonymous to `id=foo` and `.bar` means `class=bar` (probably originates from CSS).

For `note` admonition, you will want `note` class so that is 

```markdown
::: {.note}
foo
:::
```

When there is only a single class, pandoc allows to use shorter

```markdown
::: note
foo
:::
```

That is equivalent and probably preferred.
