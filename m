From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_submitting-changes.chapter.md:_add_rules_of_thu?= =?utf-8?q?mb_for_master/staging_=E2=80=A6?=
Date: Mon, 20 Sep 2021 12:03:52 +0000
Message-ID: <138052.rc712103159@nixpkgs.nixlore.dev>
In-Reply-To: <138052.patch.816a7688b402@nixpkgs.nixlore.dev>
References: <138052@nixpkgs.nixlore.dev> <138052.patch.816a7688b402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138052#discussion_r712103159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -234,6 +234,17 @@ digraph {
> [...]
>  The `master` branch is the main development branch. It should only see non-breaking commits that do not cause mass rebuilds.
>  
> +What is a mass rebuild? It's an update that takes Hydra build infrastructure long time to process (say, 8 hours).
> +
> +Here are rules of thumb that should help you decide if a change is reasonable for `master` branch:
> +
> +- Small update that rebuilds under 10 dependent packages unlikely to break users' systems. Examples are leaf package updates.
> +- Important update with rebuild count less than 1000 dependent packages and does not contain heavyweight packages like `chromium` or `firefox`.

This does not mean that every package change the browsers depend on needs to go to staging. If a browser rebuild happens than this is not a big problem but if we have 500+/1000+ rebuilds plus a browser rebuild we should definitely target staging.
