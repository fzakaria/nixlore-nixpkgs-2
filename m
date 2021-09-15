From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_submitting-changes.chapter.md:_add_rules_of_thu?= =?utf-8?q?mb_for_master/staging_=E2=80=A6?=
Date: Wed, 15 Sep 2021 22:12:01 +0000
Message-ID: <138052.rc709610813@nixpkgs.nixlore.dev>
In-Reply-To: <138052.patch.816a7688b402@nixpkgs.nixlore.dev>
References: <138052@nixpkgs.nixlore.dev> <138052.patch.816a7688b402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138052#discussion_r709610813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -234,6 +234,15 @@ digraph {
>  
>  The `master` branch is the main development branch. It should only see non-breaking commits that do not cause mass rebuilds.
>  
> +The guideline for proposed change is good for `master` branch:
> +
> +- Rebuild count is less than 1000 dependent 1000.
> +- Rebuild count is between 1000 and 2000 lightweight packages (like python depends) and does not contain heavyweight package rebuilds (like `chromium` or `firefox`).

2000 python rebuilds should probably also go to staging to not overwhelm Hydra. It is a rule of thumb. If the update is important it is easier to justify that it goes to master. If it is not important at all it should go to staging regardless.

Also it should be considered if the package update is likely to break depending packages. If so we should target staging to not break hundreds or thousands of packages.
