From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_submitting-changes.chapter.md:_add_rules_of_thu?= =?utf-8?q?mb_for_master/staging_=E2=80=A6?=
Date: Sun, 10 Oct 2021 17:08:19 +0000
Message-ID: <138052.rc725669001@nixpkgs.nixlore.dev>
In-Reply-To: <138052.rc723319796@nixpkgs.nixlore.dev>
References: <138052@nixpkgs.nixlore.dev> <138052.rc723319796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138052#discussion_r725669001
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

I don't think adding a sentence for this here is a good idea. We should stick to adding a rule of thumb instead of a precise list you can follow like a robot. Much more important than rules where to target is for contributors to understand what the staging workflow is about and why it is necessary (and in what situation we skip it). Also making this too complicated here just defeats the purpose I think (there are other branches like `r-updates`, temporary jobsets…).

Language changes don't always go to these branches: Sometimes GHC changes were in staging (especially if they relate to other changes in staging), Python changes very often are in staging, but some things are done in the `python-unstable` branch. Such changes are mostly done by core contributors and you don't need to know about them as someone reading the nixpkgs manual for the first time, I think it is sufficient to add a sentence, that sometimes special branches or temporary jobsets are used for specific subsystems of nixpkgs.

My initial point was merely that the examples were not that great and not that you were missing an important point.
