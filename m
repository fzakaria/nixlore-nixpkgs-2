From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] submitting-changes.chapter.md: explain *why* we have three branches
Date: Fri, 14 Apr 2023 08:41:21 +0000
Message-ID: <225920.rc1166502219@nixpkgs.nixlore.dev>
In-Reply-To: <225920.patch.b3fa79bb8965@nixpkgs.nixlore.dev>
References: <225920@nixpkgs.nixlore.dev> <225920.patch.b3fa79bb8965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225920#discussion_r1166502219
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -214,47 +214,87 @@ The last checkbox is fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blo
> [...]
> +The nixpkgs repo has three major branches: `master`, `staging`, and
> +`staging-next`.
> +
> +The most important distinction between them is that `staging`
> +(colored red in the diagram below) can receive commits which cause
> +a mass-rebuild (for example, anything that changes the `drvPath` of
> +`stdenv`).  The other two branches `staging-next` and `master`
> +(colored green in the diagram below) can *not* receive commits which

Colors are transient and not even visible to everyone, depending on output medium or anatomy. Also another place for double book keeping to keep the diagram and the text in sync.

We should clarify what a mass rebuild is without going into implementation details that aren't relevant here. Tried to incorporate that into the suggestion.

```suggestion
can receive commits that cause
a mass-rebuild, that is, changes to data a large amount of derivations depend on and therefore require those to be rebuilt.
The other two branches, `staging-next` and `master`, must *not* receive commits which
```
