From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] submitting-changes.chapter.md: Suggest adding cosmetic changes to .git-blame-ignore-revs
Date: Fri, 19 Aug 2022 20:41:10 +0000
Message-ID: <187498.rc950545049@nixpkgs.nixlore.dev>
In-Reply-To: <187498.patch.45a37a17ba9c@nixpkgs.nixlore.dev>
References: <187498@nixpkgs.nixlore.dev> <187498.patch.45a37a17ba9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187498#discussion_r950545049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -21,6 +21,10 @@
>  
>  - Make commits of logical units.
>  
> +- Using a separate commit, register into the `.git-blame-ignore-revs` file any commits that you believe may be distracting when using `git blame`. The most common examples include commits that introduce purely cosmetic changes, such as commits that only rename symbols or adjust indentation.
> +
> +  - It is important that a PR containing both a cosmetic commit and a commit adding the hash to the `.git-blame-ignore-revs` file be taken into the upstream `nixpkgs` repository specifically via a merge commit; if any such PR is taken in via a rebase, for example, the hash of the cosmetic commit will change to something other than what is registered in the `.git-blame-ignore-revs` file.

Sometimes this can't be avoided for example when resolving a merge conflict on a staging branch. I am not sure how we want to handle that and if we need validation logic for the commits.
