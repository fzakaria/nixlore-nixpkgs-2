From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] nixos/manual: remove md-to-db.sh
Date: Wed, 08 Feb 2023 15:39:07 +0000
Message-ID: <215324.rc1100322464@nixpkgs.nixlore.dev>
In-Reply-To: <215324.patch.a15d7335a55e@nixpkgs.nixlore.dev>
References: <215324@nixpkgs.nixlore.dev> <215324.patch.a15d7335a55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215324#discussion_r1100322464
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/breakpoint.section.md b/doc/hooks/breakpoint.section.md
> @@ -10,9 +10,7 @@ nativeBuildInputs = [ breakpointHook ];
>  When a build failure happens there will be an instruction printed that shows how to attach with `cntr` to the build sandbox.
>  
>  ::: {.note}
> -::: {.title}

Possibly because they were not nested properly. I would expect the following to be [recognized by the DocBook Writer](https://github.com/jgm/pandoc/blob/d9a7d473d990450cd6892d878b72b1dc4b79a51c/src/Text/Pandoc/Writers/DocBook.hs#L214-L217):

```markdown
:::: {.note}
::: {.title}
Title
:::

Admonition body
::::
```

But I never liked the syntax, would be better served by a heading.
