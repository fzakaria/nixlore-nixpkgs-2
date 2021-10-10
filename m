From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_submitting-changes.chapter.md:_add_rules_of_thu?= =?utf-8?q?mb_for_master/staging_=E2=80=A6?=
Date: Sun, 10 Oct 2021 09:15:53 +0000
Message-ID: <138052.rc725607068@nixpkgs.nixlore.dev>
In-Reply-To: <138052.rc723319796@nixpkgs.nixlore.dev>
References: <138052@nixpkgs.nixlore.dev> <138052.rc723319796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138052#discussion_r725607068
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -234,6 +234,21 @@ digraph {
> [...]
> +- Important update with rebuild count less than 1000 dependent packages. Batch close to 1000 should not contain heavyweight packages like `chromium` or `firefox`.
> +- Kernel updates
> +- Urgent security fixes
> +
> +Otherwise consider `staging` branch. Typical changes for `staging` are:
> +
> +- Any changes to `stdenv` (trigger full rebuld)
> +- Any core language ecosystem changes like `python` or `ghc` update (usually trigger more than 1000 dependent packages rebuild)

Added explicit wording around examples that are not `staging` but look like one:

```
Otherwise consider `staging` branch or project-specific branches where appropriate (see project-specific documentation).
Some examples:

- Any changes to `stdenv` like `gmp` or `bash` go to `staging`
- Any core language ecosystem changes like `python` go to `python-unstable`
- `ghc` or bulk haskell update goes to `haskell-updates`
```
