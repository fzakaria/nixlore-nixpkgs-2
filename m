From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: simplify rebasing instructions
Date: Mon, 30 May 2022 07:44:07 +0000
Message-ID: <175352.rc884517682@nixpkgs.nixlore.dev>
In-Reply-To: <175352.patch.d2990717f165@nixpkgs.nixlore.dev>
References: <175352@nixpkgs.nixlore.dev> <175352.patch.d2990717f165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175352#discussion_r884517682
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -62,25 +62,26 @@ many CODEOWNERS will be inadvertently requested for review.  To achieve this,
> [...]
> -# Find the common base between two branches
> -common=$(git merge-base upstream/master upstream/staging)
> -# Find the common base between your feature branch and master
> -commits=$(git merge-base $(git branch --show-current) upstream/master)
> -# Rebase all commits onto the common base
> -git rebase --onto=$common $commits
> +# Rebase your commits onto the common merge base
> +git rebase --onto upstream/staging... upstream/master

Is there supposed to be a space in the range syntax?
```suggestion
git rebase --onto upstream/staging...upstream/master
```
