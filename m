From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_submitting-changes.chapter.md:_add_rules_of_thu?= =?utf-8?q?mb_for_master/staging_=E2=80=A6?=
Date: Mon, 20 Sep 2021 23:50:35 +0000
Message-ID: <138052.rc712595600@nixpkgs.nixlore.dev>
In-Reply-To: <138052.rc712103703@nixpkgs.nixlore.dev>
References: <138052@nixpkgs.nixlore.dev> <138052.rc712103703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138052#discussion_r712595600
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -234,6 +234,17 @@ digraph {
> [...]
> +Here are rules of thumb that should help you decide if a change is reasonable for `master` branch:
> +
> +- Small update that rebuilds under 10 dependent packages unlikely to break users' systems. Examples are leaf package updates.
> +- Important update with rebuild count less than 1000 dependent packages and does not contain heavyweight packages like `chromium` or `firefox`.
> +- Kernel updates.
> +- Urgent security fixes.
> +
> +Otherwise consider `staging` branch.

I think it's reasonable to provide a few "clearly for staging" examples. Added as

"""
+Otherwise consider `staging` branch. Typical changes for `staging` are:
+
+- Any changes to `stdenv` (trigger full rebuld)
+- Any core language ecosystem changes like `python` or `ghc` update (usually trigger more than 1000 dependent packages rebuild)
"""
