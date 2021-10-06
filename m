From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_submitting-changes.chapter.md:_add_rules_of_thu?= =?utf-8?q?mb_for_master/staging_=E2=80=A6?=
Date: Wed, 06 Oct 2021 14:12:37 +0000
Message-ID: <138052.rc723319796@nixpkgs.nixlore.dev>
In-Reply-To: <138052.patch.816a7688b402@nixpkgs.nixlore.dev>
References: <138052@nixpkgs.nixlore.dev> <138052.patch.816a7688b402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138052#discussion_r723319796
X-GitHub-Login: sternenseemann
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

`ghc` updates are done independently on `haskell-updates`, so a bad example. Large scale python changes are often done using `python-unstable`. I think language infrastructure is a bad example in general, since they are quite specific.

Better examples would be core libraries I think (gmp, ...).
