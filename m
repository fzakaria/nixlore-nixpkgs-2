From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] submitting-changes.chapter.md: Suggest adding cosmetic changes to .git-blame-ignore-revs
Date: Mon, 05 Sep 2022 11:21:21 +0000
Message-ID: <187498.rc962794782@nixpkgs.nixlore.dev>
In-Reply-To: <187498.rc950545049@nixpkgs.nixlore.dev>
References: <187498@nixpkgs.nixlore.dev> <187498.rc950545049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187498#discussion_r962794782
X-GitHub-Login: fricklerhandwerk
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

We can always add validation if it appears necessary, but documenting the procedure (and the caveat if need be) is worthwhile. Otherwise most people simply won't know.
